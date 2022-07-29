From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: remove designation as broken
Date: Fri, 29 Jul 2022 14:51:39 +0000
Message-ID: <183639.rc933353222@nixpkgs.nixlore.dev>
In-Reply-To: <183639.rc933339283@nixpkgs.nixlore.dev>
References: <183639@nixpkgs.nixlore.dev> <183639.rc933339283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183639#discussion_r933353222
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -87,11 +87,13 @@ rustPlatform.buildRustPackage rec {
>      install --mode=444 -D ./misc/dist/materialized.service $out/etc/systemd/system/materialized.service
>    '';
>  
> +  doCheck = !stdenv.isDarwin;

Okay, I've added a note. In general, I'm not sure if this considered standard practice, so please do feel free to reject the PR if so.
