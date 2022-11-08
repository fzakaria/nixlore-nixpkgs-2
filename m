From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Tue, 08 Nov 2022 23:24:51 +0000
Message-ID: <198470.rc1017217898@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1017197867@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1017197867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1017217898
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -88,32 +88,32 @@ in {
>  
>      enableBrokenCiphersForSSE = mkOption {
>        type = types.bool;
> -      # Workaround can be removed at backport-time for 22.11.
> -      default = !(versionOlder stateVersion "22.11");
> +      default = versionOlder stateVersion "22.11";

@drupol I guess the confusion stems from the ordering of the arguments (and I can totally relate to that, I always have to think twice as well, otherwise I would've spotted it yesterday already ;-) )

`versionOlder` evaluates to `true` if the first argument is smaller (i.e. older) than the second one:
```
nix-repl> :l <nixpkgs/lib>
Added 402 variables.

nix-repl> stateVersion = "22.05"

nix-repl> versionOlder stateVersion "22.11"
true
```
And this is precisely what we want.
