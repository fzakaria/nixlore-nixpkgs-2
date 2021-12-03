From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 03 Dec 2021 20:31:28 +0000
Message-ID: <141650.rc762224920@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc744888620@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc744888620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r762224920
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -23,9 +23,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
> +  passthru.tests = { inherit (nixosTests) agate; };
> +
>    meta = with lib; {
> -    homepage = "https://proxy.vulpes.one/gemini/qwertqwefsday.eu/agate.gmi";
> -    changelog = "https://proxy.vulpes.one/gemini/qwertqwefsday.eu/agate.gmi";
> +    homepage = "gemini://qwertqwefsday.eu/agate.gmi";

Also, not everyone who nixpkgs uses gemini. The meta values should be a "lowest common denominator" for accessibility.
