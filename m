From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 21 Jun 2022 19:45:51 +0000
Message-ID: <158486.rc903004623@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc902666596@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc902666596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r903004623
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -3,32 +3,83 @@
> [...]
> +          <para>
> +            Specify with <varname>lib.mkForce</varname> if you want to do it yourself.
> +          </para>
> +        </note>
> +      '';
> +      type = types.nullOr types.package;
> +    };
> +    projectName = mkOption {

Because `packageOverriden` depends on `package.projectName`...

I got it! I'll use `packageOverriden.projectName` on other stuff while using `package.projectName` to make `packageOverriden`.
