From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvd: init at 0.1.1
Date: Mon, 17 May 2021 06:49:33 +0000
Message-ID: <123310.rc633263344@nixpkgs.nixlore.dev>
In-Reply-To: <123310.patch.7ceeca96d399@nixpkgs.nixlore.dev>
References: <123310@nixpkgs.nixlore.dev> <123310.patch.7ceeca96d399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123310#discussion_r633263344
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nvd/default.nix b/pkgs/tools/package-management/nvd/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = {
> +    description = "Nix/NixOS package version diff tool";
> +    homepage = "https://gitlab.com/khumba/nvd";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.khumba ];
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
  meta = with lib; {
    description = "Nix/NixOS package version diff tool";
    homepage = "https://gitlab.com/khumba/nvd";
    license = licenses.asl20;
    maintainers = with maintainers; [ khumba ];
    platforms = platforms.all;
  };
}
```
