From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sun, 08 Jan 2023 00:53:55 +0000
Message-ID: <208964.rc1064065624@nixpkgs.nixlore.dev>
In-Reply-To: <208964.rc1064046629@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev> <208964.rc1064046629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#discussion_r1064065624
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    mkdir -p $out
> +    cp -vr build/* $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

Remove it, it'll fail and there's no reason to add a script that'll fail :D

Feel free to add a TODO to add it, though!
