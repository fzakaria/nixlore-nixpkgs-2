From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linux_6_5: init, stable/LTS kernels upgrade
Date: Mon, 28 Aug 2023 10:00:45 +0000
Message-ID: <251929.c1695402102@nixpkgs.nixlore.dev>
In-Reply-To: <251929@nixpkgs.nixlore.dev>
References: <251929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251929#issuecomment-1695402102
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed

Le lun. 28 août 2023 à 11:33, K900 ***@***.***> a écrit :

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/os-specific/linux/kernel/linux-6.5.nix
> <https://github.com/NixOS/nixpkgs/pull/251929#discussion_r1307187703>:
>
> > +{ lib, fetchurl, buildLinux, ... } @ args:
> +
> +with lib;
> +
> +buildLinux (args // rec {
> +  version = "6.5";
> +
> +  # modDirVersion needs to be x.y.z, will automatically add .0 if needed
> +  modDirVersion = versions.pad 3 version;
> +
> +  # branchVersion needs to be x.y
> +  extraMeta.branch = versions.majorMinor version;
> +
> +  src = fetchurl {
> +    url = "mirror://kernel/linux/kernel/v6.x/linux-${version}.tar.xz";
> +    hash = lib.fakeHash;
>
> Missed this
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/251929#pullrequestreview-1597912458>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZREZVH65L36VBWP7SGLXXRQW5ANCNFSM6AAAAAA4BCVMVU>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
