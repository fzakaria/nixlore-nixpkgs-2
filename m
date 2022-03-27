From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gummy: init at 0.1
Date: Sun, 27 Mar 2022 09:44:55 +0000
Message-ID: <164182.rc835880454@nixpkgs.nixlore.dev>
In-Reply-To: <164182.patch.adf885ca00c8@nixpkgs.nixlore.dev>
References: <164182@nixpkgs.nixlore.dev> <164182.patch.adf885ca00c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164182#discussion_r835880454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gummy/default.nix b/pkgs/tools/misc/gummy/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    "-DUDEV_DIR=${placeholder "out"}/lib/udev"
> +  ];
> +
> +  # Fixes the "gummy start" command, without this it cannot find the binary.
> +  # Setting this through cmake does not seem to work.
> +  postPatch = ''
> +    substituteInPlace src/gummy/gummy.cpp --replace \
> +      "CMAKE_INSTALL_DAEMON_PATH" "\"${placeholder "out"}/libexec/gummyd\""

```suggestion
    substituteInPlace src/gummy/gummy.cpp \
      --replace "CMAKE_INSTALL_DAEMON_PATH" "\"${placeholder "out"}/libexec/gummyd\""
```
that is easier to append stuff and keep nice diffs.
