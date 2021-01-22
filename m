From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Fri, 22 Jan 2021 00:18:05 +0000
Message-ID: <110405.rc562282786@nixpkgs.nixlore.dev>
In-Reply-To: <110405.patch.bcff2ac7eb8c@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.patch.bcff2ac7eb8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r562282786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl-fts/default.nix b/pkgs/os-specific/linux/musl-fts/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/void-linux/musl-fts";
> +    description = "An implementation of fts(3) for musl-libc";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.pjjw ];
> +  };

```suggestion
  meta = with lib; {
    homepage = "https://github.com/void-linux/musl-fts";
    description = "An implementation of fts(3) for musl-libc";
    platforms = platforms.linux;
    license = licenses.bsd3;
    maintainers = [ maintainers.pjjw ];
  };
```
