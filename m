From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74: 7.4.21 -> 7.4.23
Date: Mon, 13 Sep 2021 07:46:09 +0000
Message-ID: <137616.rc707083964@nixpkgs.nixlore.dev>
In-Reply-To: <137616.patch.3fbb55710d31@nixpkgs.nixlore.dev>
References: <137616@nixpkgs.nixlore.dev> <137616.patch.3fbb55710d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137616#discussion_r707083964
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/7.4.nix b/pkgs/development/interpreters/php/7.4.nix
> @@ -2,8 +2,8 @@
>  
>  let
>    base = callPackage ./generic.nix (_args // {
> -    version = "7.4.21";
> -    sha256 = "0al2697d5hwq0f39rgncl1pwfxzzpc0afmr0fjvw5qjpww163v1n";
> +    version = "7.4.23";
> +    sha256 = "d1e094fe6e4f832e0a64be9c69464ba5d593fb216f914efa8bbb084e0a7a5727";

https://github.com/NixOS/nixpkgs/blob/3fbb55710d31b27c8fa5897e4e7714ea54ce06e5/pkgs/development/interpreters/php/generic.nix#L274-L277

I think both `nix-prefetch-url` and `nix-prefetch` will be okay in this case, the following two commands should produce the same result:

```plain
$ nix-prefetch-url --type sha256 "https://www.php.net/distributions/php-7.4.23.tar.bz2"
$ nix-shell -p nix-prefetch --run "nix-prefetch fetchurl --url https://www.php.net/distributions/php-7.4.23.tar.bz2"
```

And you will get the 'old value' in this way... (by adjusting the url of course)
