From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage breaks with keepBuildTree or in nix-shell
Date: Thu, 21 Apr 2022 18:41:35 +0000
Message-ID: <138554.c1105625267@nixpkgs.nixlore.dev>
In-Reply-To: <138554@nixpkgs.nixlore.dev>
References: <138554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138554#issuecomment-1105625267
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happens (on nixpkgs-unstable as of today):

```
$ nix-shell -A spotifyd
[nix-shell]$ genericBuild
unpacking sources
unpacking source archive /nix/store/nkjk9mp54v26rixkgnqfbpyin3j9c05r-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/jvij0fhc0r93br5c6pvv36vb4wr49fli-spotifyd-0.3.3-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /run/user/1000/source//Cargo.lock and /run/user/1000/spotifyd-0.3.3-vendor.tar.gz/Cargo.lock
/nix/store/sj2plsn7wz94dkwvg1wlb11pjch6r70v-diffutils-3.8/bin/diff: /run/user/1000/source//Cargo.lock: No such file or directory
/nix/store/sj2plsn7wz94dkwvg1wlb11pjch6r70v-diffutils-3.8/bin/diff: /run/user/1000/spotifyd-0.3.3-vendor.tar.gz/Cargo.lock: No such file or directory
ERROR: Missing Cargo.lock from src. Expected to find it at: /run/user/1000/source//Cargo.lock
Hint: You can use the cargoPatches attribute to add a Cargo.lock manually to the build.
exit
...

```
