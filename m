From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Mon, 18 Jul 2022 22:17:47 +0000
Message-ID: <181963.rc923905384@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923679001@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923679001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923905384
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  doCheck = true;
> +
> +  postInstall = ''
> +    mkdir -p "$out/bin"
> +    echo 'source "$(dirname "$BASH_SOURCE")/../share/ble.sh"' >"$out/bin/ble.sh"
> +    chmod +x "$out/bin/ble.sh"

That's true. I read the beginning of the emitted ble.sh and misunderstood that it also works as a executable. I'll remove chmod.
