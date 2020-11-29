From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos/pam: rework of the entire module
Date: Sun, 29 Nov 2020 16:22:38 +0000
Message-ID: <105319.rc532232100@nixpkgs.nixlore.dev>
In-Reply-To: <105319.rc532209853@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev> <105319.rc532209853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319#discussion_r532232100
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +        description = "The path to this module shared library";
> +      };
> +
> +      args = mkOption {
> +        default = [];
> +        type = types.listOf types.str;
> +        description = "Arbitrary string arguments passed to this modules.";
> +        apply = value: concatStringsSep " " (map toString value);

```suggestion
        apply = value: concatStringsSep " " (map (v: if hasInfix " " v then "[${escape [ "]" ] v}]" else v;) value);
```

Does something like this look okay to you?
