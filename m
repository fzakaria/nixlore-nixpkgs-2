From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: follow up to #250532
Date: Tue, 22 Aug 2023 13:52:16 +0000
Message-ID: <250653.rc1301684783@nixpkgs.nixlore.dev>
In-Reply-To: <250653.rc1301646422@nixpkgs.nixlore.dev>
References: <250653@nixpkgs.nixlore.dev> <250653.rc1301646422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250653#discussion_r1301684783
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
> @@ -11,12 +11,13 @@ makeSetupHook {
> [...]
> -        releaseType = if lib.versionAtLeast zig.version "0.11"
> -                      then "-Doptimize=ReleaseSafe"
> -                      else "-Drelease-safe=true";
> +        releaseType =
> +          if lib.versionAtLeast zig.version "0.11" then
> +            "-Doptimize=ReleaseSafe"
> +          else
> +            "-Drelease-safe=true";

Why the saltyness?

This conforms to the (draft) RFC 101
- https://github.com/happysalada/rfcs/blob/nix_formatting/0101-nix%20formatting.md#if-then-else
- > Two spaces are used for each indentation level, there is no vertical alignment

I know this is not implemented yet, but this was the original formatting, I don't see a reason to change the formatting in the opposite direction for no apparent gains.
