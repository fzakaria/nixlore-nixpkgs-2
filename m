From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Sat, 01 Feb 2025 16:08:48 +0000
Message-ID: <259584.rc1938299101@nixpkgs.nixlore.dev>
In-Reply-To: <259584.rc1923661224@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev> <259584.rc1923661224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#discussion_r1938299101
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow-wifi/package.nix b/pkgs/by-name/sp/sparrow-wifi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +    usbutils
> +    gpsd
> +    wirelesstools
> +    bluez
> +    aircrack-ng
> +    john
> +    iw
> +    ubertooth

Unfortunately the full path for executables that I am patching bellow is only used to check if executable is available:
https://github.com/ghostop14/sparrow-wifi/blob/b6018c5dfead5294cc2f810d34347a5b5f55aeb0/sparrowbluetooth.py#L1049C1-L1049C119

But when it actually launches it, it uses the one from PATH:
https://github.com/ghostop14/sparrow-wifi/blob/b6018c5dfead5294cc2f810d34347a5b5f55aeb0/sparrowbluetooth.py#L511
