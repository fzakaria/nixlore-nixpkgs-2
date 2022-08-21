From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 21 Aug 2022 22:38:33 +0000
Message-ID: <168787.rc950909287@nixpkgs.nixlore.dev>
In-Reply-To: <168787.rc851768751@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.rc851768751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r950909287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +, dmidecode
> +, smartmontools
> +, pciutils
> +, usbutils
> +, edid-decode
> +
> +# Conditionally recommended
> +, systemdSupport ? config.systemdSupport or stdenv.hostPlatform.isLinux

> If this is agreeable to other contributors I'll follow up with a PR to add `systemdSupport ? config.systemdSupport or stdenv.hostPlatform.isLinux` to other packages that have this flag.

We should solve that with a RFC first because right now there is no real standard.

```suggestion
, systemdSupport ? stdenv.isLinux
```
