From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getExe to get the main program of a drv
Date: Mon, 31 Jul 2023 16:35:43 +0000
Message-ID: <167247.rc1279588694@nixpkgs.nixlore.dev>
In-Reply-To: <167247.rc1279561455@nixpkgs.nixlore.dev>
References: <167247@nixpkgs.nixlore.dev> <167247.rc1279561455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167247#discussion_r1279588694
X-GitHub-Login: Artturin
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

It'll have to be a warning for at least a release as this is already used widely outside of nixpkgs
