From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 04:42:27 +0000
Message-ID: <93659.rc459848986@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459071612@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459071612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459848986
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pass.nix b/nixos/modules/security/pass.nix
> @@ -0,0 +1,200 @@
> [...]
> +            the actual material to be installed.
> +            This allows to decorate the secret with non-secret bits.
> +          '';
> +        };
> +        path = lib.mkOption {
> +          type = types.str;
> +          default = name;
> +          apply = p: if match "^/.*" p == null then "/run/pass-secrets/"+p+"/file" else p;

Isn't it already the case? on my NixOS I have:
```
tmpfs on /run type tmpfs (rw,nosuid,nodev,size=1990820k,mode=755)
```
