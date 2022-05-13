From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 14:40:11 +0000
Message-ID: <172736.rc872474732@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872060272@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872060272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872474732
X-GitHub-Login: infinisil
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

Actually recursion is kind of needed, because you can also do `var = [ "a" [ "b" [ "c" ] ] ];` in derivations.

I think for now this can stay localized here, I don't remember any need for this function anywhere else. Ideally this whole PR would be done in Nix itself, because so much functionality of Nix is straight-up copied here. But I think it's nice as a starter.
