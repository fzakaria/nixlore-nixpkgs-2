From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 13:30:56 +0000
Message-ID: <238777.rc1237008560@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237008560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  buildInputs = [ protobufc fuse3 jitterentropy ]
> +    ++ lib.lists.optional selinux libselinux;
> +
> +  mesonFlags = [
> +    (lib.strings.mesonBool "b_lto" false)
> +    (lib.strings.mesonBool "ais2031" ais2031)
> +    (lib.strings.mesonEnable "linux-devfiles" linux-devfiles)
> +    (lib.strings.mesonEnable "linux-getrandom" linux-getrandom)

```suggestion
    (lib.mesonBool "b_lto" false)
    (lib.mesonBool "ais2031" ais2031)
    (lib.mesonEnable "linux-devfiles" linux-devfiles)
    (lib.mesonEnable "linux-getrandom" linux-getrandom)
```
