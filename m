From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: throw from ghcjs.cc.outputs rather than ghcjs.cc
Date: Wed, 04 Jan 2023 10:25:49 +0000
Message-ID: <208993.rc1061337350@nixpkgs.nixlore.dev>
In-Reply-To: <208993.patch.a3a2a12fa138@nixpkgs.nixlore.dev>
References: <208993@nixpkgs.nixlore.dev> <208993.patch.a3a2a12fa138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208993#discussion_r1061337350
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -64,11 +64,17 @@ in lib.init bootStages ++ [
> [...]
> +             then {
> +               # Need to use `throw` for the `outputs` attribute so tryEval for
> +               # splicing works.  Using `null` or skipping the attribute would
> +               # cause an eval failure that `tryEval` wouldn't catch, wrecking
> +               # accessing previous stages when there is a C compiler and
> +               # everything should be fine.
> +               outputs = throw "no C compiler provided for this platform";
> +               libc = "none";

```suggestion
               libc = null;
```
