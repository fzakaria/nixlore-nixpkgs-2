From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dell-command-configure: init at 4.8.0-494
Date: Thu, 12 Oct 2023 23:37:38 +0000
Message-ID: <260715.rc1357558994@nixpkgs.nixlore.dev>
In-Reply-To: <260715.patch.4f5476d4da80@nixpkgs.nixlore.dev>
References: <260715@nixpkgs.nixlore.dev> <260715.patch.4f5476d4da80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260715#discussion_r1357558994
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dell-command-configure/default.nix b/pkgs/tools/system/dell-command-configure/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    mkdir -p $out/bin $out/lib
> +    install -t $out/lib -m644 -v command-configure/opt/dell/dcc/libhapiintf.so
> +    install -t $out/lib -m644 -v command-configure/opt/dell/dcc/libsmbios_c.so.2
> +    install -t $out/bin -m755 -v command-configure/opt/dell/dcc/cctk
> +    install -t $out/bin -m755 -v srvadmin-hapi/opt/dell/srvadmin/sbin/dchcfg
> +    for lib in $(find srvadmin-hapi/opt/dell/srvadmin/lib64 -type l); do
> +        install -t $out/lib -m644 -v $lib
> +    done

`mkdir -p` is redundant if you add `-D` to `install`.
