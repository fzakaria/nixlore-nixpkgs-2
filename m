From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: drone-runner-docker
Date: Mon, 23 Nov 2020 15:45:25 +0000
Message-ID: <104675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104675
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Drone is [already packaged](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/continuous-integration/drone/default.nix) in nixpkgs but the drone-agent is going to be [superseded](https://gitter.im/drone/drone?at=5dc257b0f26ea4729d61a5d8) by the [Drone Runners](https://github.com/drone-runners/).  However, none of them are packaged yet.  A Nix expression to package the `drone-runner-docker` would be:
```nix
{ stdenv, fetchFromGitHub, buildGoModule }:

buildGoModule rec {
  pname = "drone-runner-docker";
  version = "1.6.1";

  vendorSha256 = "15lpdliqz129yq5zgzjvndwdxngxa96g0ska4zkny7ycb3vwq0xm";

  doCheck = false;

  src = fetchFromGitHub {
    owner = "drone-runners";
    repo = pname;
    rev = "v${version}";
    sha256 = "1ca4gyiqwpgf55ibyl87wl3kim1yqmagkdaw12dknrk5nzcsxv8n";
  };

  meta = with stdenv.lib; {
    maintainers = with maintainers; [ ];
    license = licenses.unfreeRedistributable;
    description = "Continuous Integration platform built on container technology";
  };
}
```
So essentially, as you can see it is already packaged, however, I don't want to maintain it mainly because I don't know Go, so if anything fails I can't fix it.  Another point of confusion for me is the very odd [license](https://github.com/drone-runners/drone-runner-docker/blob/master/LICENSE.md) that the Drone Runners are distributed under.  Since this license is not listed in [`licenses.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix), I opted for `unfreeRedistributable`.

Summoning the maintainers of Drone: @elohmeier @vdemeester

**Metadata**

* homepage URL: https://github.com/drone-runners/drone-runner-docker
* source URL: https://github.com/drone-runners/drone-runner-docker
* license: Polyform-Small-Business-1.0.0 OR Polyform-Free-Trial-1.0.0
* platforms: all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104675
