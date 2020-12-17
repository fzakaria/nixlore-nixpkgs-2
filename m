From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g810-led: init at 0.4.2
Date: Thu, 17 Dec 2020 09:28:16 +0000
Message-ID: <92119.rc544937801@nixpkgs.nixlore.dev>
In-Reply-To: <92119.rc544584655@nixpkgs.nixlore.dev>
References: <92119@nixpkgs.nixlore.dev> <92119.rc544584655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92119#discussion_r544937801
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/g810-led/default.nix b/pkgs/misc/g810-led/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ln -s \./g810-led $out/bin/g213-led
> +    ln -s \./g810-led $out/bin/g410-led
> +    ln -s \./g810-led $out/bin/g413-led
> +    ln -s \./g810-led $out/bin/g512-led
> +    ln -s \./g810-led $out/bin/g513-led
> +    ln -s \./g810-led $out/bin/g610-led
> +    ln -s \./g810-led $out/bin/g815-led
> +    ln -s \./g810-led $out/bin/g910-led

It would have been ideal if you'd patch upstream's makefile and make it use `PREFIX` properly and then use their makefile as is. The lines here are wrong:

https://github.com/MatMoul/g810-led/blob/5ee810a520f809e65048de8a8ce24bac0ce34490/makefile#L55-L74

They should use `$(PREFIX)` there instead of `$(DESTDIR)/usr` - and it's the default value of `$(PREFIX)` according to:

https://github.com/MatMoul/g810-led/blob/5ee810a520f809e65048de8a8ce24bac0ce34490/makefile#L13

Could you contact upstream about it?
