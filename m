From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install: support installing a minimal base, then nixos-enter and complete the full install
Date: Wed, 12 May 2021 21:00:19 +0000
Message-ID: <114182.c840093228@nixpkgs.nixlore.dev>
In-Reply-To: <114182@nixpkgs.nixlore.dev>
References: <114182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114182#issuecomment-840093228
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this is why I left this open:
```
+ sudo nixos-install \
  --root /mnt \
  --system /nix/store/6z7crfix2qazn9vldfb0ybdcx78f4skw-nixos-system-raisin-21.05.20210512.9b965aa \
  --option extra-binary-caches 'https://cache.nixos.org https://colemickens.cachix.org https://nixpkgs-wayland.cachix.org https://arm.cachix.org https://thefloweringash-armv7.cachix.org' \
  --option trusted-public-keys 'cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= colemickens.cachix.org-1:bNrJ6FfMREB4bd4BOjEN85Niu8VcPdQe4F4KxVsb/I4= nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA= arm.cachix.org-1:5BZ2kjoL1q6nWhlnrbAl+G7ThY7+HaBRD9PZzqZkbnM= thefloweringash-armv7.cachix.org-1:v+5yzBD2odFKeXbmC+OPWVqx4WVoIVO6UXgnSAWFtso=' \
  --option build-cores 0 --option narinfo-cache-negative-ttl 0
don't know how to build these paths:
  /nix/store/6z7crfix2qazn9vldfb0ybdcx78f4skw-nixos-system-raisin-21.05.20210512.9b965aa
error: path '/nix/store/6z7crfix2qazn9vldfb0ybdcx78f4skw-nixos-system-raisin-21.05.20210512.9b965aa' does not exist and cannot be created

but that path *does* exist in my cachix. adding `-vvvv` seems to show it ignoring non-cachix sources (maybe because I'm only lowly `nixos` on the install media?)
