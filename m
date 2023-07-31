From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getExe to get the main program of a drv
Date: Mon, 31 Jul 2023 16:21:44 +0000
Message-ID: <167247.rc1279561455@nixpkgs.nixlore.dev>
In-Reply-To: <167247.patch.379b9c8be30e@nixpkgs.nixlore.dev>
References: <167247@nixpkgs.nixlore.dev> <167247.patch.379b9c8be30e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167247#discussion_r1279561455
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -126,4 +126,18 @@ rec {
> [...]
> +     Example:
> +       getExe pkgs.hello
> +       => "/nix/store/g124820p9hlv4lj8qplzxw1c44dxaw1k-hello-2.12/bin/hello"
> +       getExe pkgs.mustache-go
> +       => "/nix/store/am9ml4f4ywvivxnkiaqwr0hyxka1xjsf-mustache-go-1.3.0/bin/mustache"
> +  */
> +  getExe = x:
> +    "${lib.getBin x}/bin/${x.meta.mainProgram or (lib.getName x)}";

Having second thoughts about the `lib.getName x` part.

- A package *should* make its main program explicit. Explicit is good.
- When `/bin/${name}` does not exist, the error is delayed until runtime, and most likely the caller won't know why `/bin/foo`, which doesn't exist, was ever accessed. Especially if they didn't make the call to `getExe` themselves; for example when a NixOS option does it for them.

Should we make `meta.mainProgram` mandatory for `getExe`? I think we should!
