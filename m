From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dell-command-configure: init at 4.8.0-494
Date: Thu, 12 Oct 2023 23:35:02 +0000
Message-ID: <260715.rc1357555893@nixpkgs.nixlore.dev>
In-Reply-To: <260715.patch.4f5476d4da80@nixpkgs.nixlore.dev>
References: <260715@nixpkgs.nixlore.dev> <260715.patch.4f5476d4da80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260715#discussion_r1357555893
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dell-command-configure/default.nix b/pkgs/tools/system/dell-command-configure/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    src = ./.;
> +
> +    dontUnpack = true;
> +    buildPhase = ''
> +      substitute ${./wrapper-lib.c} lib.c \
> +        --subst-var-by to "${unpacked}/srvadmin-hapi/opt/dell/srvadmin/etc/omreg.d/omreg-hapi.cfg"
> +      cc -fPIC -shared lib.c -o ${wrapperLibName}
> +    '';

Instead of doing this in the `buildPhase`, I would suggest something like this (might need some tweaking):

```suggestion
    postPatch = ''
      substitute wrapper-lib.c lib.c \
        --subst-var-by to "${unpacked}/srvadmin-hapi/opt/dell/srvadmin/etc/omreg.d/omreg-hapi.cfg"
      cc -fPIC -shared lib.c -o ${wrapperLibName}
    '';
```
