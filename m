From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: 4.1.0 -> 4.2.0
Date: Mon, 04 Jan 2021 15:18:26 +0000
Message-ID: <108309.rc551379120@nixpkgs.nixlore.dev>
In-Reply-To: <108309.rc551352308@nixpkgs.nixlore.dev>
References: <108309@nixpkgs.nixlore.dev> <108309.rc551352308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108309#discussion_r551379120
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -1,61 +1,116 @@
> [...]
> +, libxkbcommon
>  , libGLU
> -, libheif
> +, wayland
> +, withFreeimage ? true
> +, freeimage
> +, withLibtiff ? true
> +, libtiff

That's not necessary since `nix` is evaluated lazily. The resulting derivation won't reference `libsomething` and if you absolutely want to you can do the following without an evaluation error:

```nix
imv.override {
  withFreeimage = false;
  freeimage = null;
}
```

Shouldn't be necessary though. This approach saves a lot of asserts in our case and makes the code simpler and easier to read and I don't know of any disadvantages, since if `withSomething` is false, `libsomething` will never be evaluated.
