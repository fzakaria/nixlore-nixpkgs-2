From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use originalSrc for nixpkgs-update bot
Date: Thu, 15 Sep 2022 17:34:19 +0000
Message-ID: <191354.rc972262357@nixpkgs.nixlore.dev>
In-Reply-To: <191354.rc972230657@nixpkgs.nixlore.dev>
References: <191354@nixpkgs.nixlore.dev> <191354.rc972230657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191354#discussion_r972262357
X-GitHub-Login: abathur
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

Right--but best I can tell these are two sides of the same coin. The log cited in the OP shows pretty clearly that this is where the bot falls over.

I see no r-ryantm update PRs for mpv. All of the bump commits on the first few pages of the commit history for the file (https://github.com/NixOS/nixpkgs/commits/f2ebc057eeddfe8bb207fdadc8d78ae1976d43ee/pkgs/applications/video/mpv/default.nix) are made by humans.

I imagine his notifications are too busy to notice this, but just in case: perhaps @ryantm has thoughts on how/whether nixpkgs vs nixpkgs-update should be accommodating this?
