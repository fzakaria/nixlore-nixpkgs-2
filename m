From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install-tools: init
Date: Wed, 12 May 2021 23:39:04 +0000
Message-ID: <122784.rc631470865@nixpkgs.nixlore.dev>
In-Reply-To: <122784.patch.7b0e0ca35e07@nixpkgs.nixlore.dev>
References: <122784@nixpkgs.nixlore.dev> <122784.patch.7b0e0ca35e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122784#discussion_r631470865
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.xml b/nixos/doc/manual/installation/installing-from-other-distro.xml
> @@ -84,12 +84,12 @@ nixpkgs https://nixos.org/channels/nixpkgs-unstable</screen>
> [...]
> -    NixOS partition. They are installed by default on NixOS, but you don't have
> +    <literal>nixos-install</literal>, but this also makes some man pages
> +    and <literal>nixos-enter</literal> available, just in case you want to chroot into your
> +    NixOS partition. NixOS installs these by default, but you don't have
>      NixOS yet..
>     </para>
> -<screen><prompt>$ </prompt>nix-env -f '&lt;nixpkgs/nixos&gt;' --arg configuration {} -iA config.system.build.{nixos-generate-config,nixos-install,nixos-enter,manual.manpages}</screen>
> +   <screen><prompt>$ </prompt>nix-env -f '&lt;nixpkgs>' -iA nixos-install-tools</screen>

I made the decision not to simplify all the way to `nix-env -iA nixpkgs.nixos-install-tools` because it could be `nixpkgs` or `nixos`, based on their channels. `<nixpkgs>` otoh can be expected to work. https://github.com/NixOS/nix/issues/684#issuecomment-154502442
