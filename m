From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Mon, 22 Jan 2024 19:03:03 +0000
Message-ID: <259196.rc1462284990@nixpkgs.nixlore.dev>
In-Reply-To: <259196.rc1461341807@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev> <259196.rc1461341807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#discussion_r1462284990
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-lock-handler/package.nix b/pkgs/by-name/sy/systemd-lock-handler/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = nixosTests.systemd-lock-handler;
> +  };
> +
> +  meta = with lib; {
> +    mainProgram = pname;

Changed. Removed `mainProgram` now that the binary installs (using the upstream `Makefile`) to `$out/lib`.
