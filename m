From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm fails to build
Date: Fri, 02 Apr 2021 15:37:06 +0000
Message-ID: <118175.c812582182@nixpkgs.nixlore.dev>
In-Reply-To: <118175@nixpkgs.nixlore.dev>
References: <118175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118175#issuecomment-812582182
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is probably that variable `$releaseDir` does not exist, and because the build shell runs without `set -u` (bad idea in my opinion, silent failures are bad), the line:
```
    for artifact in wezterm ...; do
      patchelf --set-rpath "${lib.makeLibraryPath runtimeDeps}" $releaseDir/$artifact
```
becomes
```
      patchelf --set-rpath "${lib.makeLibraryPath runtimeDeps}" /wezterm
```
thus giving:
```
patchelf: getting info about '/wezterm': No such file or directory
```
This is confirmed easily by adding `set -u`:
```
line 1311: releaseDir: unbound variable
```
`wezterm` built fine on commit https://github.com/NixOS/nixpkgs/commit/b9f0b2885b1986b12a1fe1e527b12d5c58e936dd#diff-1abd3beb2bb3cd2e8d735cb6dd514aa414f81d75887bcbbe077bfc257e5eb3f8.

I believe the regression reason is PR #113193, specifically commit 9757c7101a0527c001fa9e9832764d5dc106ff25 - `buildRustPackage: factor out install phase to cargoInstallHook`

`git log -SreleaseDir` shows related fixes for other packages:
```
commit 0177ea48e2a572360291df6bcc004a4e4eaaf00d
Author: yvt <i@yvt.jp>
Date:   Thu Mar 4 01:05:00 2021 +0900

    cfdyndns: fix build
    
    The custom installPhase got broken as the rust build scripts only
    provide $releaseDir in postInstall hooks. The default rust installPhase
    installs the same files, so the custom one is unnecessary.

commit 5e401dcd2bdb769438ef4902faeea231beeaf67a
Author: Jakub Kądziołka <kuba@kadziolka.net>
Date:   Fri Feb 26 21:59:45 2021 +0100

    alacritty: fix build
    
    Use postInstall instead of installPhase to give the cargo hooks a chance
    to set $releaseDir.

commit 3bd0b03fb3fe9c1a274f69fba39d902490ea81ea
Author: Jakub Kądziołka <kuba@kadziolka.net>
Date:   Fri Feb 26 18:55:59 2021 +0100

    tox-node: fix build
    
    The custom installPhase got broken as the rust build scripts only
    provide $releaseDir in postInstall hooks. The default rust installPhase
    installs the same files, so the custom one is unnecessary.
```
The PR #106976 is currently open but does not fix it because it is too old.

CC @danieldk as author of the regressing PR

CC @fanzeyi @steveeJ from the `wezterm` commit history
