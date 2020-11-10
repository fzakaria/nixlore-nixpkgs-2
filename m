From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bisoncpp: init
Date: Tue, 10 Nov 2020 19:11:12 +0000
Message-ID: <103316.rc520810352@nixpkgs.nixlore.dev>
In-Reply-To: <103316.patch.85db6ca8c9cc@nixpkgs.nixlore.dev>
References: <103316@nixpkgs.nixlore.dev> <103316.patch.85db6ca8c9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103316#discussion_r520810352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/bisonc++/default.nix b/pkgs/development/tools/parsing/bisonc++/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  meta = {
> +    inherit version;
> +    description = "A parser generator like bison, but it generates C++ code";
> +    license = stdenv.lib.licenses.gpl2Plus;
> +    maintainers = [stdenv.lib.maintainers.raskin];
> +    platforms = stdenv.lib.platforms.linux;
> +    homepage = "https://fbb-git.gitlab.io/bisoncpp/";
> +  };

```suggestion
  meta = with stdenv.lib; {
    inherit version;
    description = "A parser generator like bison, but it generates C++ code";
    license = licenses.gpl2Plus;
    maintainers = with maintainers; [ raskin ];
    platforms = platforms.linux;
    homepage = "https://fbb-git.gitlab.io/bisoncpp/";
  };
```
