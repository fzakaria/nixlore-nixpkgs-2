From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sun, 16 Jan 2022 22:58:25 +0000
Message-ID: <125600.rc785533081@nixpkgs.nixlore.dev>
In-Reply-To: <125600.patch.ebbc0f3005e0@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev> <125600.patch.ebbc0f3005e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#discussion_r785533081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/postmarketos-image.nix b/pkgs/os-specific/linux/anbox/postmarketos-image.nix
> @@ -0,0 +1,19 @@
> [...]
> +      url = imgroot + "/android-7.1.2_r39-anbox_arm64-userdebug.img";
> +      sha256 = "0dx8mhfcjbkak982zfh65bvy35slz5jk31yl4ara50ryrxsp32nx";
> +    };
> +    x86_64-linux = fetchurl {
> +      url = imgroot + "/android-7.1.2_r39-anbox_x86_64-userdebug.img";
> +      sha256 = "16vmiz5al2r19wjpd44nagvz7d901ljxdms8gjp2w4xz1d91vzpm";
> +    };
> +  }.${stdenv.system}

Missing or throw unsupported system to eval on unsupported platforms.
