From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 13:06:39 +0000
Message-ID: <247256.rc1288453661@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287977672@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287977672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1288453661
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xrdp.nix b/nixos/tests/xrdp.nix
> @@ -18,6 +19,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>        environment.systemPackages = [ pkgs.freerdp ];
>        services.xrdp.enable = true;
>        services.xrdp.defaultWindowManager = "${pkgs.icewm}/bin/icewm";
> +      hardware.pulseaudio.enable = true;

I have to test tbh

It's because it requires a couple of pulseaudio plugins to work, plugin compatibility is another situation and upsteam doesn't mention at all about it.
