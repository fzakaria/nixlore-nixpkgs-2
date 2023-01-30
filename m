From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: init plugins compatibility
Date: Mon, 30 Jan 2023 10:29:58 +0000
Message-ID: <213486.rc1090438426@nixpkgs.nixlore.dev>
In-Reply-To: <213486.patch.124084b8e924@nixpkgs.nixlore.dev>
References: <213486@nixpkgs.nixlore.dev> <213486.patch.124084b8e924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213486#discussion_r1090438426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/wrapper.nix b/pkgs/applications/emulators/craftos-pc/wrapper.nix
> @@ -0,0 +1,63 @@
> [...]
> +      passthru.unwrapped = craftos-pc;
> +
> +      postBuild = ''
> +        # wrapProgram can't operate on symlinks
> +        rm "$out/bin/${craftos-pc.meta.mainProgram}"
> +        makeWrapper "${craftos-pc}/bin/${craftos-pc.meta.mainProgram}" "$out/bin/${craftos-pc.meta.mainProgram}" ${mostMakeWrapperArgs}
> +      '' + lib.optionalString stdenv.isDarwin ''
> +        # wrapProgram can't operate on symlinks

```suggestion
```
We already had this comment above
