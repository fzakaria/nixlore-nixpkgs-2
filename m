From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: add networking.includeFQDNAndHostnameEntries
Date: Fri, 01 Oct 2021 14:07:19 +0000
Message-ID: <140153.rc720278803@nixpkgs.nixlore.dev>
In-Reply-To: <140153.patch.431ff2cdcd54@nixpkgs.nixlore.dev>
References: <140153@nixpkgs.nixlore.dev> <140153.patch.431ff2cdcd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140153#discussion_r720278803
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -32,6 +32,22 @@ in
>        '';
>      };
>  
> +    networking.addFQDNAndHostnameEntries = lib.mkOption {

```suggestion
    networking.includeFQDNAndHostnameEntries = lib.mkOption {
```

This is a little bit of a nit, but since we're creating a new file every time and not rewriting something in place, we're defining what it contains -- not doing the "add" verb.
