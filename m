From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joycond: init at unstable-2021-03-27
Date: Mon, 15 Mar 2021 15:52:52 +0000
Message-ID: <107099.rc594459447@nixpkgs.nixlore.dev>
In-Reply-To: <107099.patch.b47a5fd5448c@nixpkgs.nixlore.dev>
References: <107099@nixpkgs.nixlore.dev> <107099.patch.b47a5fd5448c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107099#discussion_r594459447
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/joycond/default.nix b/pkgs/os-specific/linux/joycond/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ libevdev udev ];
> +
> +  # CMake has hardcoded install paths
> +  installPhase = ''
> +    mkdir -p $out/{bin,etc/systemd/system,lib/{udev/rules.d,modules-load.d}}
> +
> +    cp ./joycond $out/bin
> +    cp $src/udev/{89,72}-joycond.rules $out/lib/udev/rules.d

```suggestion
    cp $src/udev/{89,72}-joycond.rules $out/etc/udev/rules.d
```
I believe you should copy the files to `$out/etc/udev/rules.d` instead of `$out/lib/udev/rules.d`. Then the udev rules can be installed just by adding `pkgs.joycond` to `services.udev.packages`.
