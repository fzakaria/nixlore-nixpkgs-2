From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limitcpu: init at 2.7
Date: Sat, 04 Jun 2022 15:48:12 +0000
Message-ID: <176139.rc889577493@nixpkgs.nixlore.dev>
In-Reply-To: <176139.patch.d0cdd897c347@nixpkgs.nixlore.dev>
References: <176139@nixpkgs.nixlore.dev> <176139.patch.d0cdd897c347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176139#discussion_r889577493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpulimit/default.nix b/pkgs/tools/misc/cpulimit/default.nix
> @@ -1,27 +1,29 @@
> [...]
> -    license = licenses.gpl2;
> -    maintainers = [maintainers.rycee];
> +  meta = {
> +    homepage = "https://github.com/opsengine/cpulimit";
> +    description = "CPU usage limiter";
> +    platforms = lib.platforms.unix;
> +    license = lib.licenses.gpl2;
> +    maintainers = [lib.maintainers.jsoo1];

```suggestion
  meta = with lib; {
    homepage = "https://github.com/opsengine/cpulimit";
    description = "CPU usage limiter";
    platforms = platforms.unix;
    license = licenses.gpl2;
    maintainers = with maintainers; [ jsoo1 ];
```
or like this. Matter of taste.
