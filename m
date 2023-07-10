From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cp210x-program: init at 0.4.1
Date: Mon, 10 Jul 2023 18:06:22 +0000
Message-ID: <234881.rc1258665022@nixpkgs.nixlore.dev>
In-Reply-To: <234881.rc1257498242@nixpkgs.nixlore.dev>
References: <234881@nixpkgs.nixlore.dev> <234881.rc1257498242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234881#discussion_r1258665022
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cp210x-program/default.nix b/pkgs/tools/misc/cp210x-program/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    hexdump
> +    pyusb
> +  ];
> +
> +  postInstall = ''
> +    cp -sv $out/bin/cp210x-program{.py,}

done, the thing is `cp -s` actually has a memorable argument order while `ln -s` is impossible to remember. they're both in coreutils also. there's no difference except this could've been merged already.
