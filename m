From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gen_js_api: init at 1.0.9
Date: Fri, 15 Apr 2022 05:41:38 +0000
Message-ID: <167477.rc851072101@nixpkgs.nixlore.dev>
In-Reply-To: <167477.rc848744138@nixpkgs.nixlore.dev>
References: <167477@nixpkgs.nixlore.dev> <167477.rc848744138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167477#discussion_r851072101
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gen_js_api/ojs.nix b/pkgs/development/ocaml-modules/gen_js_api/ojs.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildDunePackage rec {
> +  pname = "ojs";
> +
> +  inherit (gen_js_api) version src;
> +
> +  minimalOCamlVersion = "4.08";
> +
> +  propagatedBuildInputs = [ js_of_ocaml-compiler ];

I removed it and it seems to still build.  I'm not really familiar with how to build js_of_ocaml programs using nixpkgs, but I guess if the gen_js_api checkPhase passes, that seems like a good sign.
