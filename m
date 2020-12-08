From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Tue, 08 Dec 2020 09:41:31 +0000
Message-ID: <106336.rc538184485@nixpkgs.nixlore.dev>
In-Reply-To: <106336.patch.18b07c43043f@nixpkgs.nixlore.dev>
References: <106336@nixpkgs.nixlore.dev> <106336.patch.18b07c43043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106336#discussion_r538184485
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -50,10 +50,22 @@ in
> [...]
> +        # We need system users to be resolveable in late-boot.  nscd is the proxy between
> +        # nss-modules in NixOS and thus if you have nss-modules providing system users
> +        # (e.g. when using DynamicUser) then nscd needs to be available before late-boot is ready
> +        # We add a dependency of sysinit.target to nscd to ensure
> +        # these units are started after nscd is fully started.
> +        unitConfig.DefaultDependencies = false;
> +        wantedBy = [
> +          "sysinit.target" "nss-lookup.target" "nss-user-lookup.target"

@arianvp  do we even need "nss-lookup.target" "nss-user-lookup.target"?

```suggestion
          "sysinit.target"
```
