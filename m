From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phd2: init at 2.6.9dev1
Date: Sat, 31 Oct 2020 01:21:04 +0000
Message-ID: <102200.rc515438832@nixpkgs.nixlore.dev>
In-Reply-To: <102200.patch.d14952311e53@nixpkgs.nixlore.dev>
References: <102200@nixpkgs.nixlore.dev> <102200.patch.d14952311e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102200#discussion_r515438832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/phd2/default.nix b/pkgs/applications/science/astronomy/phd2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    description = "Telescope auto-guidance application";
> +    maintainers = [ stdenv.lib.maintainers.hjones2199 ];
> +    platforms = [ "x86_64-linux" ];
> +    license = stdenv.lib.licenses.bsd3;
> +    homepage = "https://openphdguiding.org/";
> +  };

```suggestion
  meta = with stdenv.lib; {
    homepage = "https://openphdguiding.org/";
    description = "Telescope auto-guidance application";
    license = licenses.bsd3;
    maintainers = with maintainers; [ hjones2199 ];
    platforms = [ "x86_64-linux" ];
  };
```
