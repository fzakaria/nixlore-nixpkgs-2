From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 14:57:12 +0000
Message-ID: <172736.rc872491529@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872060272@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872060272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872491529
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

> stay localized here

sgtm
