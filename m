From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Tue, 01 Nov 2022 06:11:04 +0000
Message-ID: <133537.rc1010100176@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc996706765@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc996706765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1010100176
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/samsung/4.01.17.nix b/pkgs/misc/cups/drivers/samsung/4.01.17.nix
> @@ -74,7 +74,12 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  ppdFileCommands = [ "pstosecps" "pstospl" "rastertospl" ];
> +  ppdFileCommands = [
> +    "pstosecps"
> +    "pstospl"
> +    "pstosplc"
> +    "rastertospl"

> I usually try to separate commits if their changes are conceptually different, to facilitate bisection if a bug is introduced. [...] I think the separation into two commits is justified here, what do you think?

I agree with this justification for separating / merging commits. Still I would have merged these two commits because I wouldn't have had the patience to vouch for the previous change to not change the resulting ppd files, and only change the inputs. But that's me, you are much more thorough then me! :)
