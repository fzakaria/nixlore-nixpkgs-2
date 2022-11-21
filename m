From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.readability-cli: fix build
Date: Mon, 21 Nov 2022 02:56:09 +0000
Message-ID: <202100.rc1027501755@nixpkgs.nixlore.dev>
In-Reply-To: <202100.patch.dfac3e29cb48@nixpkgs.nixlore.dev>
References: <202100@nixpkgs.nixlore.dev> <202100.patch.dfac3e29cb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202100#discussion_r1027501755
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -444,6 +444,27 @@ final: prev: {
> [...]
> +    # Need to wrap the source, instead of patching in patchPhase, because
> +    # buildNodePackage only unpacks sources in the installPhase.
> +    src = stdenv.mkDerivation {
> +      src = oldAttrs.src;
> +      name = oldAttrs.name + "-src";
> +      patchPhase = "chmod a-x readable.ts";
> +      installPhase = ''cp -r . "$out"'';
> +    };

I think you can use `srcOnly`
```suggestion
    src = srcOnly {
      name = "readability";
      src = oldAttrs.src;
      patchPhase = "chmod -x readable.ts";
    };
```
