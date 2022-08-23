From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Tue, 23 Aug 2022 20:19:03 +0000
Message-ID: <173225.rc953073657@nixpkgs.nixlore.dev>
In-Reply-To: <173225.rc950957498@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.rc950957498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r953073657
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, libuuid
> +, openjdk11
> +, gperftools
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Surelog";
> +  version = "2022.05.15";

I don't have time today to do a more thorough review but, yes: if there are already some built-in tags that get advanced every now and then, let's use that, and try to encourage upstream to update more frequently as needed, rather than using random dates. In particular it makes the support/QA process much simpler to have aligned version numbers.

If we need to switch version schemes I don't think it's that terrible (it kind of messes with `nix-env`'s `compareVerions` path, but that's normally OK) but it would be nice to get it right the first time.
