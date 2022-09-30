From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update liquidsoap and dependencies to 2.1.2
Date: Fri, 30 Sep 2022 18:40:36 +0000
Message-ID: <193518.rc984860098@nixpkgs.nixlore.dev>
In-Reply-To: <193518.rc984771810@nixpkgs.nixlore.dev>
References: <193518@nixpkgs.nixlore.dev> <193518.rc984771810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193518#discussion_r984860098
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
> @@ -2,15 +2,15 @@
> [...]
>    pname = "pcre";
> -  version = "7.4.6";
> +  version = "7.5.0";
>  
>    useDune2 = true;
>  
> -  minimalOCamlVersion = "4.08";
> +  minimalOCamlVersion = "4.12";

in nixpkgs it seems fine, for external consumers that might be different (though that's always different).

The only alternative is packaging the old one as ocaml_pcre_746 or something. But that will still break.

I'm not sure why the ocaml subsystem in nixpkgs "supports" such a wide version range anyways though. It's quite different from how other languages in nixpkgs do things.

I might be missing some details but having a policy for generally only supporting the last two minor versions similar to python seems reasonable to me.

Anyways, should I be bumping the version constraint for the library consumers as well in this case?
