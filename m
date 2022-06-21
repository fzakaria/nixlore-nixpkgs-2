From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 21 Jun 2022 18:03:26 +0000
Message-ID: <158486.rc902917454@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc902666596@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc902666596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r902917454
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

> You already have `programs.singularity.package` which has a passthru attribute `projectName`

Maybe I shouldn't worry about backward-compatibility and customization too much. People who want something different should be able to tweak it themselves.

Update: It just come to me that I place this option to deal with the possibility that packageOverriden could be forcefully overrided with a package of different `projectName`.
