From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Wed, 24 Feb 2021 17:55:14 +0000
Message-ID: <100433.c785260550@nixpkgs.nixlore.dev>
In-Reply-To: <100433@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#issuecomment-785260550
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr as far as I'm concerned, this feature is ready 🙂 (though I'm not sure who I could ping to get it merged)

As @flokli noticed, we've got a small shortcoming that when you upgrade from an older kernel to 5.8+, the kernel version assertion _passes_ and thus Nix compiles a configuration which then fails at runtime during `nixos-rebuild switch` (because the system is still running on the older kernel); imho trying to somehow solve this is not worth the hassle, as upgrading the kernel is anyway a "big change" that almost always requires `reboot` (which will work correctly), but feel free to add your 5 cents.
