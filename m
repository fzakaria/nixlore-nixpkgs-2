From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: 8.1.3 -> 9.1.2, add rdpclient
Date: Mon, 02 May 2022 11:15:00 +0000
Message-ID: <171165.rc862763655@nixpkgs.nixlore.dev>
In-Reply-To: <171165.patch.e3a4076faadb@nixpkgs.nixlore.dev>
References: <171165@nixpkgs.nixlore.dev> <171165.patch.e3a4076faadb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171165#discussion_r862763655
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -61,22 +86,29 @@ buildGoModule rec {
> [...]
> +      cp -r ${webassets}/* webassets/
> +      make lib/web/build/webassets
> +
> +      cp -r ${rustDeps}/. .
> +    '';
>  
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = false;

At this point, the test suite contains several tests that do impure things, e.g. it fails looking up the `nixbld` sandbox user for some reason, it tries to spawn the sandbox user's shell (`/noshell`) and can not find it, etc.
