From: "lstrojny" <lstrojny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Sun, 19 Mar 2023 21:31:55 +0000
Message-ID: <221845.rc1141474652@nixpkgs.nixlore.dev>
In-Reply-To: <221845.rc1141032561@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.rc1141032561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1141474652
X-GitHub-Login: lstrojny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -170,19 +170,19 @@ let
>                ln -s ${extraInit} $out/lib/php.ini
>  
>                if test -e $out/bin/php; then
> -                wrapProgram $out/bin/php --set PHP_INI_SCAN_DIR $out/lib
> +                wrapProgram $out/bin/php --set-default PHP_INI_SCAN_DIR $out/lib

Just to make sure we are not talking past each other, let me restate my understanding of the situation.

The `php` executable in nix is a wrapper script that sets `PHP_INI_SCAN_DIR` so that nix can load a custom php.ini at a non-default location. That stock php.ini loads whatever extensions are available.

Because there are tools out there, that set `PHP_INI_SCAN_DIR` to a custom location. What those tools are attempting to achieve is to be able to load a completely different PHP configuration and make that persistent for all sub processes.

Now, the whole point is, that once a custom ini location is specified, all stock configuration from nix is gone and instead (not additionally!) the custom configuration is loaded. That’s exactly the same behavior as if nix would not set the stock nix configuration via `PHP_INI_SCAN_DIR` but instead use the built-in php.ini location.

```
php --info | grep -E "Additional .ini files|Configuration File \(php.ini\)"
Configuration File (php.ini) Path => /nix/store/s7rgnbhfbrbli6py2f726hd89ch54r73-php-8.2.3/lib
Additional .ini files parsed => /nix/store/vn7h4va52s0gbhys2chiwdkr3rxnzvz1-php-with-extensions-8.2.3/lib/php.ini
```

```
/nix/store/vn7h4va52s0gbhys2chiwdkr3rxnzvz1-php-with-extensions-8.2.3/bin/.php-wrapped --info | grep -E "Additional .ini files|Configuration File \(php.ini\)"
Configuration File (php.ini) Path => /nix/store/s7rgnbhfbrbli6py2f726hd89ch54r73-php-8.2.3/lib
Additional .ini files parsed => (none)
```

That’s why using `--set-default` is the right choice. It behaves symmetrically to `PHP_INI_SCAN_DIR` vs. built-in location and is exactly what any tool would expect that tinkers with `PHP_INI_SCAN_DIR`.

What `composer/xdebug-handler` does under the hood is to copy all of the current configuration except the settings that enable xdebug. Conceptually, one could implement functionality that does something similar but for opcache so that the current process is restarting without opcache. Or without PDO, or xmlreader or whatever. 

Point is: dropping all stock configuration is the right thing, as it’s the job of the tool building upon `PHP_INI_SCAN_DIR` to reconfigure PHP in whatever way desired.
