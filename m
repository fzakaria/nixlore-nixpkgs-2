From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: don't use iptables-nftables
Date: Mon, 18 Jan 2021 10:18:34 +0000
Message-ID: <109722.rc559457050@nixpkgs.nixlore.dev>
In-Reply-To: <109722.rc559451357@nixpkgs.nixlore.dev>
References: <109722@nixpkgs.nixlore.dev> <109722.rc559451357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109722#discussion_r559457050
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -16,6 +16,19 @@ with stdenv.lib;
> [...]
> +  ebtables-compat = stdenv.mkDerivation {
> +    pname = "ebtables-compat";
> +    version = ebtables.version;
> +    src = null;
> +    buildInputs = [ ebtables ];
> +    buildCommand = ''
> +      mkdir -p $out/bin
> +      ln -sf ${ebtables}/bin/ebtables-legacy $out/bin/ebtables

If we rename it for everyone, I think it'll lead to conflicts elsewhere. Specifically, there's a binary named 'ebtables' in 'iptables-nftables-compat' already, which is what this should eventually switch to use (once the nixos default firewall switches to iptables-nftables I think?).

I also suspect renaming the ebtables-legacy binary would require updating quite a few packages. I'm willing to do it if we think it's the right path, but I'm not convinced it is.

One other alternative could be to patch libvirt's build system to allow configuring this path, which the autotools libvirt builder supported (https://github.com/euank/nixpkgs/blob/6485019f6aaf6d23dbd5699f38d5e947f6504c2a/pkgs/development/libraries/libvirt/default.nix#L66), but the current meson builder doesn't, resulting in needing a hack like this or some other solution.

Do you have any thoughts on what the right path is here given the above? Is there anything else I should be considering?
