From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: init at 2.2.0
Date: Thu, 23 Sep 2021 19:19:47 +0000
Message-ID: <138975.rc715085354@nixpkgs.nixlore.dev>
In-Reply-To: <138975.rc714300483@nixpkgs.nixlore.dev>
References: <138975@nixpkgs.nixlore.dev> <138975.rc714300483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138975#discussion_r715085354
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sydbox/default.nix b/pkgs/os-specific/linux/sydbox/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    make -C syd check
> +  '';
> +
> +  postInstall = if installTests then ''
> +    moveToOutput bin/syd-test $installedTests
> +  '' else ''
> +    # Tests are installed despite --disable-installed-tests
> +    rm -f -r $out/bin/syd-test $out/libexec

I usually add `-f` when using `rm` non‐interactively as it may otherwise prompt for confirmation when deleting files not marked as writable.

Is there a reason for omitting it?
