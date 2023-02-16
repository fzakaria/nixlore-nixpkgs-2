From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Thu, 16 Feb 2023 13:18:06 +0000
Message-ID: <215316.rc1108461206@nixpkgs.nixlore.dev>
In-Reply-To: <215316.patch.5390c91033af@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev> <215316.patch.5390c91033af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#discussion_r1108461206
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
> @@ -59,11 +63,19 @@ in stdenv.mkDerivation {
>        "-DENABLE_DAEMON=${mkFlag enableDaemon}"
>        "-DENABLE_CLI=${mkFlag enableCli}"
>        "-DINSTALL_LIB=${mkFlag installLib}"
> +      # breaks on darwin or with clangStdenv and is a noop otherwise
> +      "-DRUN_CLANG_TIDY=OFF"

Keep styling?

```suggestion
      "-DRUN_CLANG_TIDY=OFF" # breaks on darwin or with clangStdenv and is a noop otherwise
```
