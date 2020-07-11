From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications installed via nix-env crashes outside nixos
Date: Sat, 11 Jul 2020 10:09:13 +0000
Message-ID: <92579.c657032840@nixpkgs.nixlore.dev>
In-Reply-To: <92579@nixpkgs.nixlore.dev>
References: <92579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92579#issuecomment-657032840
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Yeah, our fontconfig first tries to load from `/etc/fonts/@configVersion@/fonts.conf`, and if it fails, from `/etc/fonts/fonts.conf`. We don't currently provide `/etc/fonts/@configVersion@/fonts.conf` at all, and generate the `/etc/fonts` dynamically in the NixOS module system.

I did some archeology on `config-compat.patch` - This was introduced 2014 in c0e2aceef46033e43ab8b4f6aa0b36b25ba35f3d to still support applications using pre-2.11 fontconfig. I consider this a NixOS-internal workaround, not a API that non-NixOS distros should use.

@ishan9299, can you check what version of fontconfig your main distro runs with? Maybe it's outdated, or otherwise incompatible.
