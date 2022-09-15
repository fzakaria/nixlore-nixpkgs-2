From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use originalSrc for nixpkgs-update bot
Date: Thu, 15 Sep 2022 16:58:40 +0000
Message-ID: <191354.rc972230657@nixpkgs.nixlore.dev>
In-Reply-To: <191354.patch.ff44e1f9dd26@nixpkgs.nixlore.dev>
References: <191354@nixpkgs.nixlore.dev> <191354.patch.ff44e1f9dd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191354#discussion_r972230657
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -185,6 +185,15 @@ rec {
> [...]
> +        update bot wants to find outputHash of the src but
> +        we use inner derivation as the src. (update bot is
> +        looking at outer.src.outputHash and the value is at
> +        outer.src.src.outputHash). Abusing passthru to tell
> +        a white lie about our src (claiming our src is
> +        inner.src).
> +        */
> +        src = unresholved.src;

This looks really problematic. For one, I often use `.src` to investigate package issues, and overwriting it here would probably cause a few head scratches.

What do wrapped packages do to workaround this problem? For example, `mpv`?
