From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Sat, 22 Jan 2022 23:40:53 +0000
Message-ID: <151919.rc790196209@nixpkgs.nixlore.dev>
In-Reply-To: <151919.rc775006994@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.rc775006994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r790196209
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gt/default.nix b/pkgs/os-specific/linux/gt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ bash-completion libconfig libusbgx];
> +
> +  meta = {
> +    description = "Linux command line tool for setting up USB gadgets using configfs";
> +    license = with lib.licenses; [ asl20 ];
> +    maintainers = with lib.maintainers; [ lheckemann ];
> +    platforms = lib.platforms.linux;
> +  };

```
[linus@ordnungsamd:~/nixpkgs/master]$ rg 'licenses? = (with )?lib' | wc -l
20143

[linus@ordnungsamd:~/nixpkgs/master]$ rg 'licenses? = (with )?licen' | wc -l
15400
```
doesn't look very de facto to me. If preferring `with lib;` on all of meta is _documented_ somewhere though, I'm happy to change this.
