From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Thu, 02 Mar 2023 15:44:15 +0000
Message-ID: <211341.rc1123310226@nixpkgs.nixlore.dev>
In-Reply-To: <211341.rc1118123449@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.rc1118123449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1123310226
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    curl
> +    gtk3
> +    webkitgtk
> +  ];
> +
> +  # To add the libraries to the rpath, needed or the program segfaults
> +  NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath buildInputs}";
> +  dontPatchELF = true;

Yeah but `dontPatchELF` prevents it from removing a lot of unnecessary runtime references. See the difference in closure size below:

```
[nix-shell:~/.cache/nixpkgs-review/pr-211341/nixpkgs]$ nix path-info -Sh /nix/store/p32vnnl6pw72zs53m9c3w0qpbbpk5q1q-sonobus-1.6.2  # straight from this PR as of d0ad888a4
/nix/store/p32vnnl6pw72zs53m9c3w0qpbbpk5q1q-sonobus-1.6.2	 593.3M

[nix-shell:~/.cache/nixpkgs-review/pr-211341/nixpkgs]$ nix path-info -Sh /nix/store/c1w40v5wfkva9l5b1vi2i9q3ybbxrqir-sonobus-1.6.2  # with my suggested change
/nix/store/c1w40v5wfkva9l5b1vi2i9q3ybbxrqir-sonobus-1.6.2	  97.2M
```

If we want to set rpath manually (e.g. if it does turn out to be needed for the vst plugins, which I didn't test), I would add it in a `postFixup` like `patchelf --add-rpath ${lib.makeLibraryPath [ libGL libX11 libXcursor libXext libXinerama libXrandr ]} $out/bin/sonobus $out/lib/vst3/*/Contents/x86_64-linux/*.so` and remove them from `buildInputs` since the cross splicing would still resolve the target deps correctly
