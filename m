From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 31 Oct 2022 18:36:00 +0000
Message-ID: <133537.rc1009741744@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc996706765@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc996706765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1009741744
X-GitHub-Login: Yarny0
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

I usually try to separate commits if their changes are conceptually different, to facilitate bisection if a bug is introduced.  Here, the first commit should not affect the package's output at all (besides its hash), while the second commit intentionally alters the output, as it fixes an oversight that was already present for a long time.  I think the separation into two commits is justified here, what do you think?
