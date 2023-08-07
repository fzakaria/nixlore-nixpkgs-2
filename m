From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: init at 1.0.3
Date: Mon, 07 Aug 2023 22:57:05 +0000
Message-ID: <247773.rc1286444177@nixpkgs.nixlore.dev>
In-Reply-To: <247773.rc1286309195@nixpkgs.nixlore.dev>
References: <247773@nixpkgs.nixlore.dev> <247773.rc1286309195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247773#discussion_r1286444177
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

One hand, yes. That would be neat and the main reason I didn't do it because I know little about cross compiling and less about wasm/wasi.

Other hand, if this addresses an immediate need of more than one package, I'd think it had a place in all-packages, even if it's no 10/10 solution. Also: From the (very limited) exposure I had, the wasm ecosystem (so far) doesn't seem to rely on binary libraries (`.a` or `.so`), and most projects just seem to compile a bunch of rust source in one go. So the question stands which wasm projects could even profit from the power of a full blown cross nixpkgs at this point in time?

**EDIT** and btw, I'd be positively stoked if you now told me that the wasm ecosystem is actually further along than I think
