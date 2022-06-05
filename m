From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra: init at 0.13.3
Date: Sun, 05 Jun 2022 09:45:34 +0000
Message-ID: <176009.rc889672745@nixpkgs.nixlore.dev>
In-Reply-To: <176009.patch.73bd0e02cb2e@nixpkgs.nixlore.dev>
References: <176009@nixpkgs.nixlore.dev> <176009.patch.73bd0e02cb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176009#discussion_r889672745
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/infra/default.nix b/pkgs/applications/networking/cluster/infra/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, buildGo118Module, fetchFromGitHub }:
> +
> +buildGo118Module rec {

I think you can use something along these lines to build on darwin, change`buildGo118Module` to `buildGoModule` and on `pkgs/top-level/all-packages.nix`:

```
if stdenv.hostPlatform.isDarwin then buildGoModule = buildGo117Module;
```

NOTE: Did not tested but should work :P
