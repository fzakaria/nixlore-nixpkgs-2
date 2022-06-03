From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: Let escapeSystemdPath be correct for more paths
Date: Fri, 03 Jun 2022 19:01:43 +0000
Message-ID: <171643.rc889255035@nixpkgs.nixlore.dev>
In-Reply-To: <171643.patch.27136a4743dc@nixpkgs.nixlore.dev>
References: <171643@nixpkgs.nixlore.dev> <171643.patch.27136a4743dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171643#discussion_r889255035
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -40,10 +40,39 @@ rec {
> [...]
> +      else escapeSystemd (removePrefix "/" (removeSuffix "/" s));
> +
> +  # Escape a string according to the rules described in systemd.unit(5).
> +  # e.g. "My Container 1" becomes "My\x20Container\x201".
> +  #
> +  # NOTE: this implementation is not fully compliant with systemd.
> +  # Many characters which aren't ASCII alphanumerics are incorrectly
> +  # passed through unescaped.

This comment basically rephrases what the one above `escapeSystemdPath` already says.
I'd fold one into the other and/or avoid duplication.
