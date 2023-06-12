From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: init at 1.22.0
Date: Mon, 12 Jun 2023 08:53:01 +0000
Message-ID: <236839.rc1226314957@nixpkgs.nixlore.dev>
In-Reply-To: <236839.rc1226071466@nixpkgs.nixlore.dev>
References: <236839@nixpkgs.nixlore.dev> <236839.rc1226071466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236839#discussion_r1226314957
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -0,0 +1,40 @@
> +{ buildGoModule, lib, installShellFiles, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "deck";
> +  version = "1.22.0";
> +  sha = "7447a09";

> The `sha` variable will be pass to `ldflags`.

It is a bit confusing at first, you shouldn't make it a `buildGoModule` attribute in that case.

It's better to wrap it in a `let/in` clause before `buildGoModule` so we can immediately see what are the relevant attributes.
