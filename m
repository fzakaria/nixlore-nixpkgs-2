From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: k3sVersion 1.19.4-k3s1 -> 1.20.0+k3s2
Date: Wed, 20 Jan 2021 09:46:15 +0000
Message-ID: <109253.c763478305@nixpkgs.nixlore.dev>
In-Reply-To: <109253@nixpkgs.nixlore.dev>
References: <109253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109253#issuecomment-763478305
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 the hash needs no change because that is the version of the docker image to be used by kube3d cli, which happens at run time.

@giolekva thanks for this PR. It makes a lot of sense that you want to use the latest k3s version, but I think we should keep the same k3d version used upstream. It's easy to pick a different version with the k3d cli if you need to

But maybe be should make it easier to override the k3s version in the derivation, in case you want to use a different one.
I suggest to do this:

```nix
{ lib, buildGoModule, fetchFromGitHub, installShellFiles
,  k3sVersion? "1.19.4-k3s1" }:
```

and delete this:
```nix
let
  k3sVersion = "1.19.4-k3s1";
in
```

with those changes, you can do this to override the default k3s version:
```nix
pkgs.kube3d.override { k3sVersion = "1.20.0-k3s2"; };
```
