From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meslo-lgs-nf: init at git-2020-03-22
Date: Sun, 27 Dec 2020 18:31:54 +0000
Message-ID: <107745.rc549149579@nixpkgs.nixlore.dev>
In-Reply-To: <107745.patch.4e9e2ed1a603@nixpkgs.nixlore.dev>
References: <107745@nixpkgs.nixlore.dev> <107745.patch.4e9e2ed1a603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107745#discussion_r549149579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/meslo-lgs-nf/default.nix b/pkgs/data/fonts/meslo-lgs-nf/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = {
> +    description = "Meslo Nerd Font patched for Powerlevel10k";
> +    homepage = "https://github.com/romkatv/powerlevel10k-media";
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = with stdenv.lib.maintainers; [ bbigras ];
> +    platforms = with stdenv.lib.platforms; all;
> +  };

```suggestion
  meta = with stdenv.lib; {
    description = "Meslo Nerd Font patched for Powerlevel10k";
    homepage = "https://github.com/romkatv/powerlevel10k-media";
    license = licenses.asl20;
    maintainers = with maintainers; [ bbigras ];
    platforms = platforms.all;
  };
```
