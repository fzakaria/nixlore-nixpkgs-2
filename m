From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krew: init at 0.4.0
Date: Wed, 25 Nov 2020 19:23:30 +0000
Message-ID: <104910.rc530596900@nixpkgs.nixlore.dev>
In-Reply-To: <104910.patch.46f2b86dc3f7@nixpkgs.nixlore.dev>
References: <104910@nixpkgs.nixlore.dev> <104910.patch.46f2b86dc3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104910#discussion_r530596900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/krew/default.nix b/pkgs/development/tools/krew/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = {
> +    description = "Package manager for kubectl plugins";
> +    homepage = "https://github.com/kubernetes-sigs/krew";
> +    maintainers = with maintainers; [ vdemeester ];
> +    license = stdenv.lib.licenses.asl20;
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = with stdenv.lib; {
    description = "Package manager for kubectl plugins";
    homepage = "https://github.com/kubernetes-sigs/krew";
    maintainers = with maintainers; [ vdemeester ];
    license = licenses.asl20;
    platforms = platforms.unix;
  };
```
