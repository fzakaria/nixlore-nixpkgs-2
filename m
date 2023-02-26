From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Sun, 26 Feb 2023 17:32:03 +0000
Message-ID: <211341.rc1118123682@nixpkgs.nixlore.dev>
In-Reply-To: <211341.patch.57221929c932@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.patch.57221929c932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1118123682
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    sed -i -e '/juce::juce_recommended_lto_flags/d' CMakeLists.txt
> +    patchShebangs linux/install.sh
> +  '';
> +
> +  # The program does not provide any CMake install instructions
> +  installPhase = lib.optionalString (stdenv.isLinux) ''
> +    cd ../linux
> +    ./install.sh "$out"

```suggestion
    runHook preInstall
    cd ../linux
    ./install.sh "$out"
    runHook postInstall
```

Don't forget to run hooks if you set a custom phase
