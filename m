From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: Let escapeSystemdPath be correct for more paths
Date: Fri, 03 Jun 2022 19:04:04 +0000
Message-ID: <171643.rc889256698@nixpkgs.nixlore.dev>
In-Reply-To: <171643.patch.27136a4743dc@nixpkgs.nixlore.dev>
References: <171643@nixpkgs.nixlore.dev> <171643.patch.27136a4743dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171643#discussion_r889256698
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -40,10 +40,39 @@ rec {
> [...]
> +
> +  # Escape a string according to the rules described in systemd.unit(5).
> +  # e.g. "My Container 1" becomes "My\x20Container\x201".
> +  #
> +  # NOTE: this implementation is not fully compliant with systemd.
> +  # Many characters which aren't ASCII alphanumerics are incorrectly
> +  # passed through unescaped.
> +  escapeSystemd = str: let

Given that `escapeSystemdExecArg` also lives in this file, this function name reads too generic to me unless the former will also make use of it.
