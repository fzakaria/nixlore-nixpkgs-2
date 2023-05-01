From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.11 -> 1.1.0-alpha.12
Date: Mon, 01 May 2023 20:43:49 +0000
Message-ID: <229309.rc1181878155@nixpkgs.nixlore.dev>
In-Reply-To: <229309.patch.ed99bd0fb942@nixpkgs.nixlore.dev>
References: <229309@nixpkgs.nixlore.dev> <229309.patch.ed99bd0fb942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229309#discussion_r1181878155
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -17,24 +17,28 @@ let
> [...]
> +      "tracing-forest-0.1.5" = "sha256-L6auSKB4DCnZBZpx7spiikhSOD6i1W3erc3zjn+26Ao=";
>      };
>    };
>  
>    KANIDM_BUILD_PROFILE = "release_nixos_${arch}";
>  
> +  patches = [
> +    ./cpu-opt-level.patch

Could you include this via fetchpatch (e.g. with `https://github.com/bjornfor/kanidm/commit/5d7ecc83d69bcc23da439abb8674a6d7da0951f6.patch`)? This is more common for patches that we try to bring upstream.

I can't really say wether this change is desirable at all, according to this [discussion](https://github.com/kanidm/kanidm/pull/1590#issuecomment-1529576062).
