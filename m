From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: init at 0.3.2
Date: Mon, 14 Nov 2022 18:32:00 +0000
Message-ID: <201135.rc1021922732@nixpkgs.nixlore.dev>
In-Reply-To: <201135.patch.b676b764e7de@nixpkgs.nixlore.dev>
References: <201135@nixpkgs.nixlore.dev> <201135.patch.b676b764e7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201135#discussion_r1021922732
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, rustPlatform, stdenv, darwin, installShellFiles }:

As mentioned, elsewhere in Nixpkgs it's usually done like this

```Suggestion
{ lib, fetchFromGitHub, rustPlatform, stdenv, Security, installShellFiles }:
```

an then explicitly inherited from `darwin` at `callPackage`.

I have no idea why that is (I'd much rather the frameworks were available as regular attrs for `callPackage` magic) but note that this goes against the currently practiced convention.
