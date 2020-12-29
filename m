From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.pdlib: init at 1.0.2
Date: Tue, 29 Dec 2020 11:28:08 +0000
Message-ID: <107855.rc549670116@nixpkgs.nixlore.dev>
In-Reply-To: <107855.rc549529045@nixpkgs.nixlore.dev>
References: <107855@nixpkgs.nixlore.dev> <107855.rc549529045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107855#discussion_r549670116
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/pdlib/default.nix b/pkgs/development/php-packages/pdlib/default.nix
> @@ -0,0 +1,24 @@
> +{ buildPecl, lib, pkgs }:
> +let
> +  pname = "pdlib";
> +  version = "1.0.2";
> +in
> +buildPecl {
> +  inherit pname version;

Applying this diff would break eval because version is needed as a variable in the `src` attribute, so it would require to make it a `rec`ursive attribute, which isn't included in this patch.

Also, I'm more in favor of the style that @aanderse used in this PR to begin with to make the scope simpler.
