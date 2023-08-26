From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sat, 26 Aug 2023 20:46:13 +0000
Message-ID: <251465.rc1306563922@nixpkgs.nixlore.dev>
In-Reply-To: <251465.r1597043562@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.r1597043562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1306563922
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcpkg/default.nix b/pkgs/development/tools/vcpkg/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "C++ Library Manager";
> +    homepage = "https://vcpkg.io/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ guekka gracicot ];
> +  };

```suggestion
  meta = {
    description = "C++ Library Manager";
    homepage = "https://vcpkg.io/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ guekka gracicot ];
    platforms = lib.platforms.all;
  };
```
