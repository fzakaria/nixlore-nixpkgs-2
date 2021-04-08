From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Thu, 08 Apr 2021 14:50:18 +0000
Message-ID: <118365.rc609785334@nixpkgs.nixlore.dev>
In-Reply-To: <118365.rc609781650@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev> <118365.rc609781650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#discussion_r609785334
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -29,20 +30,27 @@
> [...]
>        src = ./fix-paths.patch;
>        inherit asciidoc;
>      })
> +    ./fix-docs.patch
> +    # Fix 32bit datetime issue, use this upstream patch until 3.1.2 lands
> +    # https://gitlab.gnome.org/GNOME/tracker/-/issues/292
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/tracker/-/merge_requests/401.diff";

Or fetch directly by commit hash
