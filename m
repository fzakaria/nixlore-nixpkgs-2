From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: init at 1.0.3
Date: Mon, 07 Aug 2023 22:18:04 +0000
Message-ID: <247773.rc1286426221@nixpkgs.nixlore.dev>
In-Reply-To: <247773.rc1286309195@nixpkgs.nixlore.dev>
References: <247773@nixpkgs.nixlore.dev> <247773.rc1286309195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247773#discussion_r1286426221
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/rustc-wasm.nix b/pkgs/servers/ldap/lldap/rustc-wasm.nix
> @@ -0,0 +1,17 @@
> [...]
> +        kernel.name = "unknown";
> +        abi.name = "unknown";
> +      };
> +    };
> +  };
> +}).overrideAttrs (attrs: {
> +  configureFlags = attrs.configureFlags ++ ["--set=build.docs=false"];
> +})

Sounds like a job for a dedicated and very thought out PR, possibly one that expands `pkgsCross.wasi32.rustc` to also cover `wasm32-unknown-unknown`, or one that introduces `pkgsCross.wasm32`
