From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f2c: init at 20200916
Date: Thu, 03 Jun 2021 11:28:28 +0000
Message-ID: <125360.rc644713203@nixpkgs.nixlore.dev>
In-Reply-To: <125360.rc644689081@nixpkgs.nixlore.dev>
References: <125360@nixpkgs.nixlore.dev> <125360.rc644689081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125360#discussion_r644713203
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/f2c/default.nix b/pkgs/development/tools/f2c/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/man/man1
> +    install -m755 f2c $out/bin
> +    install -m755 xsum $out/bin
> +    install f2c.1t $out/share/man/man1

This unfortunately garbles the man page by forcing it to 80 chars width (which makes it pretty hard to read).
