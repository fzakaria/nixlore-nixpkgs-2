From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sat, 03 Jul 2021 08:34:13 +0000
Message-ID: <127489.rc663337493@nixpkgs.nixlore.dev>
In-Reply-To: <127489.rc663332781@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.rc663332781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r663337493
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -111,6 +111,7 @@ let
>          [( if (attrs.hasRunfiles or false) then mkPkgV "run"
>              # the fake derivations are used for filtering of hyphenation patterns
>            else { inherit pname version; tlType = "run"; }

Good catch, this is a bug (even before the PR). The hyphenation patterns are in `tlType == "run"` only. I suggest we test for `tlType == "run"` in `combine.nix` (less performant maybe, but more robust).
