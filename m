From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11.vulkan_beta: init at 450.56.11
Date: Thu, 17 Sep 2020 11:44:04 +0000
Message-ID: <97882.rc490178017@nixpkgs.nixlore.dev>
In-Reply-To: <97882.rc489401890@nixpkgs.nixlore.dev>
References: <97882@nixpkgs.nixlore.dev> <97882.rc489401890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97882#discussion_r490178017
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -32,6 +32,19 @@ rec {
> [...]
> +      persistencedVersion = "450.57";
> +      settingsVersion = "450.57";
> +      sha256_64bit = "1k64h8sp4rf6kc7liypznjgkmxi67njy1s8xy2r341fhl62pl010";
> +      settingsSha256 = "1clbj9a3kv3j8jg35c197gd7b3f9f9f4h9ll5hlax95hdg12lgan";
> +      persistencedSha256 = "17747z1fsbiznfsmahxmz8kmhwwcjanpfih60v5mwzk63gy4i3d5";
> +      url = https://developer.nvidia.com/vulkan-beta-4505611-linux;
> +    }
> +    else throw "Unsupported platform for nvidia-x11.vulkan_beta: ${stdenv.hostPlatform.system}";

Corrected (by allowing on i686, it seems as though this release does include the 32 bit libraries, I'm unable to test this though).
