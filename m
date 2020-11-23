From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoSubmodule with runVend gets stuck in a loop and eats all my disk space when trying to package Filecoin
Date: Mon, 23 Nov 2020 17:49:47 +0000
Message-ID: <104691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104691
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Try and build the accompanying derivation
2. Wait for it to hit the `vend` step
3. Run `ps aux | grep vend`
4. Run `sudo ls -al /proc/<pid from step 3>/fd`
5. Observe how the process continouosly grabs a file descriptor to a path such as `/build/source/vendor/github.com/filecoin-project/lotus...`, except that over the course of a few minutes `github.com/filecoin-project/lotus` is repeated in the path many, many times.

By the time I killed the build, it had chewed through 30 gigs+ of disk space, and the file descriptor was pointing to:
```
/build/source/vendor/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/filecoin-project/lotus/github.com/aws/aws-sdk-go-v2/models/apis/ecs/2014-11-13/docs-2.json
```
**Expected behavior**

Setting `runVend = true` should not recursively duplicate the entire source tree and eat all your disk space.

**Screenshots**
N/A

**Additional context**

I suspect that there is a loop in the git submodules of the source repository, and runVend results in that being followed for as long as there is space.

**Notify maintainers**
@kalbasit @zowoq @Mic92

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03.3254.16b3b1eef03 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(raghav): `"home-manager-20.03, unstable-21.03pre251181.dd1b7e377f6"`
 - channels(root): `"nixos-20.03.3254.16b3b1eef03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
Derivation:
```
{ stdenv, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
  pname = "lotus";
  version = "1.2.1";

  src = fetchFromGitHub {
    owner = "filecoin-project";
    repo = pname;
    rev = "v${version}";
    sha256 = "1y2bycj2xk2s9vwcr2v8dn9hnfymwlh8n7a0cjkfzyzq0mz8xky4";
    fetchSubmodules = true;
  };

  runVend = true;
  vendorSha256 = stdenv.lib.fakeSha256;

  doCheck = false;

  subPackages = [
    "cmd/lotus"
  ];

  meta = with stdenv.lib; {
    homepage = "https://docs.lotu.sh/";
    description = "Lotus is an implementation of the Filecoin Distributed Storage Network.";
    license = with licenses; [ mit asl2 ];
    maintainers = with maintainers; [ RaghavSood ];
  };
}

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104691
