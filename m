From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl succeeds on status http 300 Multiple Choices
Date: Mon, 30 Jan 2023 11:43:32 +0000
Message-ID: <213560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213560
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`http 300 Multiple Choices` is a rare error when fetching by tag from github

workaround: fetch by commit hash

problem: fetchurl does not throw on http 300

https://github.com/NixOS/nixpkgs/blob/9eabff18b4665e1f9198396ef4297f70966b7251/pkgs/build-support/fetchurl/builder.sh#L45-L55

`curl --fail` does not catch http 300

example url:
```console
$ curl https://github.com/flashlight/wav2letter/archive/v0.2.tar.gz
the given path has multiple possibilities: #<Git::Ref:0x00007f3eeb54ca00>, #<Git::Ref:0x00007f3eeb54c640>
```
```console
$ curl https://github.com/flashlight/wav2letter/archive/v0.2.tar.gz -O --silent -w "%{http_code}"
300
```
`fetchurl` is called by `fetchzip` is called by `fetchFromGitHub`

failing fetchFromGitHub expression
```sh
nix-build -E 'with import <nixpkgs> {}; 
fetchFromGitHub {
  owner = "flashlight";
  repo = "wav2letter";
  rev = "v0.2";
  sha256 = "";
}
'
```
```
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/dmgjlg8ncmdq5wgjzn5bzxd7dkmwcxv8-source.drv
resolved derivation: '/nix/store/dmgjlg8ncmdq5wgjzn5bzxd7dkmwcxv8-source.drv' -> '/nix/store/j2n3y6k9j7bwxa6wpkaljx6g3hw6kxkf-source.drv'...
building '/nix/store/j2n3y6k9j7bwxa6wpkaljx6g3hw6kxkf-source.drv'...

trying https://github.com/flashlight/wav2letter/archive/v0.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   105  100   105    0     0    112      0 --:--:-- --:--:-- --:--:--   112
unpacking source archive /build/v0.2.tar.gz
tar: This does not look like a tar archive

gzip: stdin: not in gzip format
tar: Child returned status 1
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /build/v0.2.tar.gz
error: builder for '/nix/store/j2n3y6k9j7bwxa6wpkaljx6g3hw6kxkf-source.drv' failed with exit code 1;
       last 10 log lines:
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   105  100   105    0     0    112      0 --:--:-- --:--:-- --:--:--   112
       > unpacking source archive /build/v0.2.tar.gz
       > tar: This does not look like a tar archive
       >
       > gzip: stdin: not in gzip format
       > tar: Child returned status 1
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /build/v0.2.tar.gz
       For full logs, run 'nix log /nix/store/j2n3y6k9j7bwxa6wpkaljx6g3hw6kxkf-source.drv'.
error: build of '/nix/store/dmgjlg8ncmdq5wgjzn5bzxd7dkmwcxv8-source.drv' failed
```
> tar: This does not look like a tar archive

because the downloaded file contains
```
the given path has multiple possibilities: #<Git::Ref:0x00007f3eeb54ca00>, #<Git::Ref:0x00007f3eeb54c640>
```
git blame: @davidak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213560
