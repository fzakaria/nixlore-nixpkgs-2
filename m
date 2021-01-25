From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Mon, 25 Jan 2021 15:49:05 +0000
Message-ID: <110405.rc563828569@nixpkgs.nixlore.dev>
In-Reply-To: <110405.rc563659009@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.rc563659009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r563828569
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -1,47 +1,100 @@
> [...]
> +  meta = with lib; {
>      homepage = "https://sourceware.org/elfutils/";
>      description = "A set of utilities to handle ELF objects";
> -    platforms = lib.platforms.linux;
> -    license = lib.licenses.gpl3;
> -    maintainers = [ lib.maintainers.eelco ];
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

i didn't adjust this, but it looks like the licensing is multifarious here, see NEWS- 
```
 The license is now GPLv2/LGPLv3+ for the libraries and GPLv3+ for stand-alone
 programs. There is now also a formal CONTRIBUTING document describing how to
 submit patches.
```
how do we handle multiple licenses for different bits? this doesn't seem to split nicely.
