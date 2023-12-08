From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 21:48:58 +0000
Message-ID: <243169.rc1421053033@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420849716@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420849716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1421053033
X-GitHub-Login: dblsaiko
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

Usually I would use plural too but here it's to keep consistency in naming with options you can specify multiple times which are also singular:

```
kdc = [
  "kerberos.mit.edu"
  "kerberos-1.mit.edu"
  "kerberos-2.mit.edu:750"
];
```

Using `coercedTo` so you can specify a single one as is seems like a good idea though. Should I also use that in the definition of the normal config option as opposed to `value = either (listOf atom) atom;`?
