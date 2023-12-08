From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 17:57:30 +0000
Message-ID: <243169.rc1420849716@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.fed77d170513@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.fed77d170513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1420849716
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/krb5-conf-format.nix b/nixos/modules/security/krb5/krb5-conf-format.nix
> @@ -0,0 +1,87 @@
> [...]
> +    options = {
> +      include = mkOption {
> +        default = [ ];
> +        description = mdDoc ''
> +          Files to include in the Kerberos configuration.
> +        '';
> +        type = listOf path;
> +      };

I won't make this a blocker, I know that this kind of naming is used more places, but I think I prefer using plural "includes", "includedirs" and so on. It makes it inherently clear that the type is supposed to be a list. It also might serve as a difference between normal sections and these "metasections".

Alternatively, if we keep this naming scheme, it would be kinda nice to allow for a single include by type coercion to avoid surprises.

```suggestion
      include = mkOption {
        default = [ ];
        description = mdDoc ''
          Files to include in the Kerberos configuration.
        '';
        type = coercedTo path singleton (listOf path);
      };
```
