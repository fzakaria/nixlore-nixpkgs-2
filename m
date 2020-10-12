From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Mon, 12 Oct 2020 18:18:38 +0000
Message-ID: <100066.rc503461266@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc503453822@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc503453822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r503461266
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -28,7 +32,15 @@
> [...]
> +assert stdenv.lib.assertMsg (!ngspiceSupport)
> +  "nspiceSupport is deprecated. Use withNgspice instead.";
> +assert stdenv.lib.assertMsg (!oceSupport)
> +  "oceSupport is deprecated. Use withOCE instead.";
> +assert stdenv.lib.assertMsg (!scriptingSupport)
> +  "scriptingSupport is deprecated. Use withScripting instead.";
> +assert stdenv.lib.assertMsg (!withOCCT)
> +  "withOCCT is deprecated. Use withOCC instead.";

You mean take out these deprecation assertions? I'm happy to do that if you think it's better. If we leave them in, how long before I should come back and take them all out?

And don't worry about the many rounds of edits, better to get this right the first time than to have to come back and fix it later :)
