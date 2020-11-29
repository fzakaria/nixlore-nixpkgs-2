From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.vendor-reset: init at 0.0.18
Date: Sun, 29 Nov 2020 04:29:38 +0000
Message-ID: <105280.rc532153688@nixpkgs.nixlore.dev>
In-Reply-To: <105280.patch.a192892a5786@nixpkgs.nixlore.dev>
References: <105280@nixpkgs.nixlore.dev> <105280.patch.a192892a5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105280#discussion_r532153688
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/gnif/vendor-reset";
> +    description = "Kernel module that is capable of resetting hardware devices";
> +    maintainers = with maintainers; [ chiiruno ];
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;

Looks like it's also broken on aarch64 - maybe make this just:

```suggestion
    platforms = [ "x86_64-linux" ];
```
