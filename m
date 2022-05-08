From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mandoc: Leave shell argument quoting to nix
Date: Sun, 08 May 2022 21:32:45 +0000
Message-ID: <172060.rc867544249@nixpkgs.nixlore.dev>
In-Reply-To: <172060.patch.42548249d3b9@nixpkgs.nixlore.dev>
References: <172060@nixpkgs.nixlore.dev> <172060.patch.42548249d3b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172060#discussion_r867544249
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -53,7 +53,9 @@ in {
>        # see: https://inbox.vuxu.org/mandoc-tech/20210906171231.GF83680@athene.usta.de/T/#e85f773c1781e3fef85562b2794f9cad7b2909a3c
>        extraSetup = lib.mkIf config.documentation.man.generateCaches ''
>          ${makewhatis} -T utf8 ${
> -          lib.concatMapStringsSep " " (path: "\"$out/${path}\"") cfg.manPath
> +          lib.escapeShellArgs (
> +            map (path: "$out/${path}") cfg.manPath

This now also escapes the `$` which needs to be substituted. Not sure if `placeholder` would work here.
