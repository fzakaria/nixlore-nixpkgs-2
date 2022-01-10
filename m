From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Mon, 10 Jan 2022 11:29:37 +0000
Message-ID: <153211.rc781112075@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc781067760@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc781067760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r781112075
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # This file itself is rather new, so we accept unknown parameters to be forward
> +  # compatible. This is generally not recommended, because typos go undetected.
> +  ...
> +}:
> +let
> +  seqIfNot = cond: if !cond then builtins.seq else a: b: b;
> +  # If cond, force `a` before returning any attr
> +  seqIfNotAttrs = cond: a: lib.mapAttrs (_: v: seqIfNot cond a v);

`?`'s strange operator priority compared to `.` and function application biased my choice here, but that was entirely unnecessary.
