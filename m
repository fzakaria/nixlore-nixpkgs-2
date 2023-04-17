From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 17 Apr 2023 17:20:08 +0000
Message-ID: <197547.rc1169049453@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1158936066@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1158936066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1169049453
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -256,6 +256,7 @@ rec {
>  
>        merged =
>          let collected = collectModules
> +          specialArgs.class or null

I don't see why it would be expensive to have a separate argument for this.

And using `specialArgs` for this seems wrong to me, they're "special" args because they're just like custom arguments, but more infinite-recursion safe. This change would make `.class` have special semantics relevant for the module system evaluation, which breaks that pattern. It could also break user code fwiw.

> which seems useful.

I'd rather we not expose this to modules at first, unless we have a clear need for it. And if we do have a clear need for it, I'd expose it as `config._module.class` instead, because that definitely won't break user code.
