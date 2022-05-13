From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 14:56:01 +0000
Message-ID: <172736.rc872490378@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872060272@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872060272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872490378
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -994,4 +996,177 @@ rec {
> [...]
> +        # https://github.com/NixOS/nix/blob/2.8.0/src/libexpr/eval.cc#L1981-L2036
> +        stringValue = value:
> +          # We can't just use `toString` on all derivation attributes because that
> +          # would not put path literals in the closure. So we explicitly copy
> +          # those into the store here
> +          if builtins.typeOf value == "path" then "${value}"
> +          else if builtins.typeOf value == "list" then toString (map stringValue value)
> +          else toString value;

>  Ideally this whole PR would be done in Nix itself, because so much functionality of Nix is straight-up copied here.

Anything you do in Nix itself is not pinnable and needs extra care for compatibility. I'd take an expression library over complex builtins any day. Take the fetching builtins for instance, they're almost impossible to fix without breaking someone's code irreversibly, as their SHAs will be wrong.
