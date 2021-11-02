From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Tue, 02 Nov 2021 07:25:09 +0000
Message-ID: <139075.rc740775298@nixpkgs.nixlore.dev>
In-Reply-To: <139075.rc733615550@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.rc733615550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r740775298
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -498,38 +385,237 @@ in
> [...]
> +          keep-derivations = true
> +        '';
> +        description = "Additional text appended to <filename>nix.conf</filename>.";
> +      };
> +
> +      settings = mkOption {
> +        type = types.submodule {
> +          freeformType = semanticConfType;

I cannot recall where I saw them. Maybe I have mixed something up. Sorry for that.

It seems that the generators produce strings instead of files. It then makes more sense to attach the validation through package overriding or similar approaches.
