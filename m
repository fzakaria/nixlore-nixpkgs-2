From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: fix build on darwin
Date: Sat, 27 Feb 2021 13:50:51 +0000
Message-ID: <114533.rc584124573@nixpkgs.nixlore.dev>
In-Reply-To: <114533.patch.a1a6da54185c@nixpkgs.nixlore.dev>
References: <114533@nixpkgs.nixlore.dev> <114533.patch.a1a6da54185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114533#discussion_r584124573
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -20,6 +20,13 @@ let newPython = python3.override {
> [...]
>        };
> +      patches = oldAttrs.patches or [] ++ [
> +        # don't raise import error on non-linux os.
> +        (fetchpatch {
> +          url = "https://github.com/nir0s/distro/commit/25aa3f8c5934346dc838387fc081ce81baddeb95.patch";
> +          sha256 = "0m09ldf75gacazh2kr04cifgsqfxg670vk4ypl62zv7fp3nyd5dc";
> +        })
> +      ];

Maybe add a comment about removing the patch one distro can be upgraded to >=1.2.0.

Should be possible from conan 1.29.0 onwards.
