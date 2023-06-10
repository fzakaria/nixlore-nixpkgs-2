From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kfilt: init at 0.0.8
Date: Sat, 10 Jun 2023 10:37:10 +0000
Message-ID: <236962.rc1225273144@nixpkgs.nixlore.dev>
In-Reply-To: <236962.patch.acd7f373d537@nixpkgs.nixlore.dev>
References: <236962@nixpkgs.nixlore.dev> <236962.patch.acd7f373d537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236962#discussion_r1225273144
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kfilt/default.nix b/pkgs/applications/networking/cluster/kfilt/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, buildGo120Module, fetchFromGitHub }:
> +
> +buildGo120Module rec {

```suggestion
buildGoModule rec {
```

`buildGoModule` already points to `1.20`[^1] and is preferred.

If this package happens to fail to build with some new go version `buildGoModule` then points to, another maintainer temporarily overwrites this in the `all-packages.nix` instead :)

[^1]: https://github.com/NixOS/nixpkgs/blob/ae766d59b07c450e0f1de8a1bfd6529089f40849/pkgs/top-level/all-packages.nix#L24960
