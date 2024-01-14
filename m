From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Sun, 14 Jan 2024 00:27:28 +0000
Message-ID: <250953.rc1451631266@nixpkgs.nixlore.dev>
In-Reply-To: <250953.rc1441700159@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev> <250953.rc1441700159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#discussion_r1451631266
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -26,10 +44,27 @@ in buildPythonApplication rec {
> [...]
> +  pythonPath = with pythonPackages; [
> +    bsddb3
> +    pyicu
> +    pygobject3
> +    pycairo
> +    jsonschema
> +    mock
> +    lxml

Are these libraries needed at build time, not at test time?
If so, leave them as they are, but if not, you forgot to move them.
