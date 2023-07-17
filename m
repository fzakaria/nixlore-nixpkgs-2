From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Mon, 17 Jul 2023 16:10:38 +0000
Message-ID: <194908.rc1265592989@nixpkgs.nixlore.dev>
In-Reply-To: <194908.patch.f80819d1d5f5@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.patch.f80819d1d5f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r1265592989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
> @@ -56,29 +56,36 @@ in writeScript "update-${pname}" ''
>  
>    # this is a list of sha256 and tarballs for both arches
>    # Upstream files contains python repr strings like b'somehash', hence the sed dance
> -  shasums=`cat $HOME/shasums | sed -E s/"b'([a-f0-9]{64})'?(.*)"/'\1\2'/ | grep tar.bz2`
> +  shasums=`cat $HOME/shasums | sed -E s/"b'([a-f0-9]{64})'?(.*)"/'\1\2'/ | grep "\(tar.bz2\|dmg\)" | grep -v mac-EME-free`

```suggestion
  shasums=$(cat $HOME/shasums | sed -E s/"b'([a-f0-9]{64})'?(.*)"/'\1\2'/ | grep "\(tar.bz2\|dmg\)" | grep -v mac-EME-free)
```
