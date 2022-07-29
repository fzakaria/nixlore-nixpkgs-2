From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Fri, 29 Jul 2022 20:57:56 +0000
Message-ID: <181963.rc933612333@nixpkgs.nixlore.dev>
In-Reply-To: <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r933612333
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installFlags = [ "INSDIR=$(out)/share" ];
> +  postInstall = ''
> +    mkdir -p "$out/bin"
> +    cat <<EOF >"$out/bin/blesh-share"
> +    #!${runtimeShell}
> +    # Run this script to find the ble.sh shared folder
> +    # where all the shell scripts are living.
> +    echo "$out/share/ble.sh"

`blesh-share` should return the data directory name but not the script file. Also, the install target is strange. Currently, the related script files are somehow installed in `$(out)/share`, but they should be installed in `$(out)/share/blesh`.

```suggestion
    echo "$out/share/blesh"
```
