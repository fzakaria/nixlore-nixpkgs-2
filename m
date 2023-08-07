From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: init at 1.0.3
Date: Mon, 07 Aug 2023 19:25:40 +0000
Message-ID: <247773.rc1286309195@nixpkgs.nixlore.dev>
In-Reply-To: <247773@nixpkgs.nixlore.dev>
References: <247773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247773#discussion_r1286309195
X-GitHub-Login: bendlas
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

Good move extracting this. Though I'm wondering if it wouldn't make sense pulling it into `all-packages.nix` and (at least partially) resolving https://github.com/NixOS/nixpkgs/issues/89426 ...
