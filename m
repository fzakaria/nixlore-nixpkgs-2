From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linux_6_5: init, stable/LTS kernels upgrade
Date: Mon, 28 Aug 2023 09:33:23 +0000
Message-ID: <251929.rc1307187703@nixpkgs.nixlore.dev>
In-Reply-To: <251929.patch.4e4d4ed5c754@nixpkgs.nixlore.dev>
References: <251929@nixpkgs.nixlore.dev> <251929.patch.4e4d4ed5c754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251929#discussion_r1307187703
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-6.5.nix b/pkgs/os-specific/linux/kernel/linux-6.5.nix
> @@ -0,0 +1,18 @@
> [...]
> +  modDirVersion = versions.pad 3 version;
> +
> +  # branchVersion needs to be x.y
> +  extraMeta.branch = versions.majorMinor version;
> +
> +  src = fetchurl {
> +    url = "mirror://kernel/linux/kernel/v6.x/linux-${version}.tar.xz";
> +    hash = lib.fakeHash;

Missed this
