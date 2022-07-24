From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sun, 24 Jul 2022 15:29:42 +0000
Message-ID: <181963.rc928275156@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc927587676@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc927587676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928275156
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  postInstall = ''
> +    mkdir -p "$out/bin"
> +    cat <<SCRIPT >"$out/bin/ble.sh-share"
> +    #!${runtimeShell}
> +    # Run this script to find the ble.sh shared folder
> +    # where all the shell scripts are living.
> +    echo "$out/share/ble.sh"
> +    SCRIPT

Hmm, I don't think EOF is the default, as I have seen many people avoid EOF and use EOS or else. But it is actually EOF here, so I'm not so reluctant to switch to it.
