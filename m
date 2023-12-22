From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 09:51:31 +0000
Message-ID: <251687.rc1434902574@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1431382709@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1431382709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434902574
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +        #
> +        # resolver = {};
> +
> +        virtualHosts = mkMerge [
> +          {
> +            "${mainDomain}" = {
> +              serverAliases = if isNull cfg.config.httpSafeOrigin then [ ] else [ sandboxDomain ];
> +              # NOTE: I see no reason not to enable ACME and forcing SSL if you enable Nginx for

Because without any proxy configuration Cryptpad won't work out of the box because it relies on SSL and two separate domain names to function securely. And given the nature of Cryptpad, there really isn't any reason to use it without security best practices in place. Nginx because it appears to be the most used, judging from experience and a quick and dirty word count:
```sh
arrakis:~/code/nixpkgs [master]$ grep -roh nginx . | wc -w
    1667
arrakis:~/code/nixpkgs [master]$ grep -roh caddy . | wc -w
     232
arrakis:~/code/nixpkgs [master]$
```
I wouldn't mind having a caddy configuration built in too though! Something like `configureCaddy` in addition to `configureNginx` and have them both default to `false`? With an assertion that you can't enable both at the same time? Maybe you can copy paste a version of your Caddy config into here? I see no harm in having more options for that.
My personal philosophy is to have as few options enabled as necessary to have a working, batteries included experience.
