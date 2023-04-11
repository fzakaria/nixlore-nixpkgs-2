From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Tue, 11 Apr 2023 00:19:02 +0000
Message-ID: <225503.rc1162185172@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1161991858@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1161991858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1162185172
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -73,6 +225,11 @@ let
>            fi
>          '';
>        };
> +
> +      # tlshell is a GUI for tlmgr, which cannot be used in the Nix store

Ah, and to make `tlshell` work, we must extract its `tlpkg/` folder too. Incidentally, the `tlpkg/` folders contain plenty of `postaction`'s which maybe we are supposed to run anyway. So I have pulled out `texlive.infra` until we have a generic approach to the `tlpkg/` folder (probably a `tlType == "tlpkg"` container, to avoid polluting `$TEXMFDIST`).
