From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Wed, 18 Jan 2023 09:35:03 +0000
Message-ID: <211341.rc1073298153@nixpkgs.nixlore.dev>
In-Reply-To: <211341.patch.57221929c932@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.patch.57221929c932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1073298153
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # https://github.com/NixOS/nixpkgs/issues/19098
> +    # Also, I get issues with linking without that, not sure why
> +    sed -i -e '/juce::juce_recommended_lto_flags/d' CMakeLists.txt
> +    patchShebangs linux/install.sh
> +  '';
> +
> +  # The program does not provide any CMake install instructions
> +  installPhase = ''

Same here:

```suggestion
  installPhase = lib.optionalString (stdenv.isLinux) ''
    cd ../linux
    ./install.sh "$out"
  ''
```
