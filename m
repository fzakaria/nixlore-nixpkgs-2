From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: autopatchelf bundled binaries
Date: Thu, 22 Jun 2023 08:21:20 +0000
Message-ID: <238886.rc1238177516@nixpkgs.nixlore.dev>
In-Reply-To: <238886.rc1238138751@nixpkgs.nixlore.dev>
References: <238886@nixpkgs.nixlore.dev> <238886.rc1238138751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238886#discussion_r1238177516
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -597,6 +597,11 @@ final: prev: {
>  
>    wrangler = prev.wrangler.override (oldAttrs: {
>      meta = oldAttrs.meta // { broken = before "16.13"; };
> +    buildInputs = with pkgs.llvmPackages; [ libraries.libcxx libunwind ] ++ lib.optional stdenv.isLinux pkgs.autoPatchelfHook;

greetings @wegank  !

Appreciate your time, especially since you've reviewed/merged many of my PRs

I am happy to make a change, but I just want to understand better what is reasoning for such change.

From the link that you have provided I understand

- `with (import <nixpkgs> {}); is bad`, since it add a lot of things into scope, but should not be an issue here
- `When more than one with used, it’s not clear anymore where the names are coming from.`, true, but in here `with` is scoped to `buildInputs`
- `Scoping rules for with are not intuitive, see this [Nix issue for details](https://github.com/NixOS/nix/issues/490).`  Yes, I am aware that `with` doesn't shadow local variables

which of those is concern ? or please specify

again, appreciate your time, my questions are merely for educational purpose
