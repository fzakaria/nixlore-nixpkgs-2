From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limitcpu: init at 2.7
Date: Fri, 03 Jun 2022 18:53:51 +0000
Message-ID: <176139.rc889247807@nixpkgs.nixlore.dev>
In-Reply-To: <176139.patch.d0cdd897c347@nixpkgs.nixlore.dev>
References: <176139@nixpkgs.nixlore.dev> <176139.patch.d0cdd897c347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176139#discussion_r889247807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpulimit/default.nix b/pkgs/tools/misc/cpulimit/default.nix
> @@ -1,26 +1,27 @@
> [...]
> +    cp src/cpulimit $out/bin
> +  '';
>  
>    meta = with lib; {
>      homepage = "http://limitcpu.sourceforge.net/";
>      description = "A tool to throttle the CPU usage of programs";
> -    platforms = with platforms; linux ++ freebsd;
> +    platforms = with platforms; linux ++ freebsd ++ darwin;

```suggestion
    platforms = platforms.unix;
```
