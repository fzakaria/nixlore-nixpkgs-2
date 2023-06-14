From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Wed, 14 Jun 2023 01:22:29 +0000
Message-ID: <236695.rc1228864091@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225993579@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225993579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1228864091
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tiltfive/control-panel.nix b/pkgs/games/tiltfive/control-panel.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    install -Dm755 control_panel $dest/
> +
> +
> +    popd
> +
> +    mkdir -p $out/share/applications
> +    install -Dm644 usr/share/applications/${pname}.desktop -t $out/share/applications

> This seems to be a fairly common pattern in nixpkgs. Is there a concrete style recommendation against this?

90 occurrences in a codebase of 80k+ packages? This is not "fairly common".

> Right, but what is the reason to not do this? 

1. it creates a useless dependency link, making static debugging a little more difficult.
2. sometimes `pname` is not perfectly parameterizable. E.g. the GitHub repository of `openmsx` is `openMSX/openMSX`. What we should do? Pass it under a obfuscated combination of string splitting?
3. being effectively a constant, using `pname` makes no real difference to understand the code. It is just harder to read and conveys nothing useful.
