From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Wed, 13 Jul 2022 13:28:33 +0000
Message-ID: <181347.rc920078957@nixpkgs.nixlore.dev>
In-Reply-To: <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.patch.a7fab34279f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r920078957
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -63,6 +63,110 @@ in
>          };
>        };
>      };
> +    qcnl.settings = mkOption {

I wonder if I should have used `aesmd.config` instead of `aesmd.settings` when I added the module. As far as I understand, `settings` is mostly used for configuration options which we don't explicitly define within the module definition. For the QCNL config options here, however, the definition is exhaustive. 

Maybe you should even strip the extra attribute altogether (`qcnl.pccsUrl`, `pcnl.useSecureCert`, ...).
