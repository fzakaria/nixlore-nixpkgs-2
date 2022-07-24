From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sun, 24 Jul 2022 15:13:19 +0000
Message-ID: <181963.rc928272998@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc928271018@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc928271018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928272998
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p "$out/bin"
> +    cat <<SCRIPT >"$out/bin/blesh-share"
> +    #!${runtimeShell}
> +    # Run this script to find the ble.sh shared folder
> +    # where all the shell scripts are living.
> +    echo "$out/share/ble.sh"
> +    SCRIPT
> +    chmod +x "$out/bin/blesh-share"

Is it guaranteed to be there even when it is installed by configure.nix?
Then it's okay to remove this part and we can update the docs. Docs say that there is no way to decide the path of `share` directory and describes a solution of `PACKAGE-share`.
