From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Wed, 18 Jan 2023 09:33:52 +0000
Message-ID: <211341.rc1073296837@nixpkgs.nixlore.dev>
In-Reply-To: <211341.patch.57221929c932@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.patch.57221929c932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1073296837
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    webkitgtk
> +  ];
> +
> +  # To add the libraries to the rpath, needed or the program segfaults
> +  NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath buildInputs}";
> +  dontPatchELF = true;
> +
> +  postPatch = ''

Since this is only needed on Linux (at least I assume so since the script is `linux/install.sh`), make it optional, so it does not get patched on darwin.

```suggestion
  postPatch = lib.optionalString (stdenv.isLinux) ''
    # needs special setup on Linux, dunno if it can work on Darwin
    # https://github.com/NixOS/nixpkgs/issues/19098
    # Also, I get issues with linking without that, not sure why
    sed -i -e '/juce::juce_recommended_lto_flags/d' CMakeLists.txt
    patchShebangs linux/install.sh
''
```

If a patch is needed for darwin as well, add it with

```
+ lib.optionalString (stdenv.isDarwin) ''
  ...
''
