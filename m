From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: 2022.20 -> 2023.01
Date: Sun, 08 Jan 2023 21:15:11 +0000
Message-ID: <208787.rc1064203386@nixpkgs.nixlore.dev>
In-Reply-To: <208787.rc1064186112@nixpkgs.nixlore.dev>
References: <208787@nixpkgs.nixlore.dev> <208787.rc1064186112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208787#discussion_r1064203386
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -76,12 +96,32 @@ stdenv.mkDerivation rec {
> [...]
> -    mainProgram = "v";
> -    platforms = platforms.all;
> -  };
> +  preFixup = ''
> +    # We need to patch the shebang of file "lib/cmd/tools/git_pre_commit_hook.vsh"
> +    # and file "lib/vlib/v/tests/script_with_no_extension"
> +    # Going from "#!/usr/bin/env -S v -raw-vsh-tmp-prefix tmp"
> +    # To "#!$out/v -raw-vsh-tmp-prefix tmp"

The default shebang patcher didn't recognize those shebangs (probably due to the `#!/usr/bin/env -S`, so I went this route instead. While it would probably work if patched with `patchShebangs`, the real reason the V developers decided to use `#!/usr/bin/env` is that V could be installed from anywhere. It made more sense to me to just fix it to our actual V instead
