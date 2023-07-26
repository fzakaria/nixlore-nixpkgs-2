From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 26 Jul 2023 05:46:44 +0000
Message-ID: <240329.rc1274404005@nixpkgs.nixlore.dev>
In-Reply-To: <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1274404005
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      --replace 'comtypes = "~=1.1.11"' ' '
> +  '';
> +
> +  meta = with lib; {
> +    description = "A highly efficient, powerful and fast anime scraper";
> +    homepage = "https://github.com/justfoolingaround/animdl";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ PassiveLemon ];

```suggestion
    maintainers = with maintainers; [ passivelemon ];
```
This has to be lowercase because it's defined in lower case in `maintainers/maintainer-list.nix` and afaik we only allow lower case maintainer entrys. Please change this for every package, after that it should be good to go. You can check if the package build fines localy if you execute `nix-build -A $pname` or python3Package.$pname etc.. in the root of your nixpkgs repo
