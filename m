From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Fri, 06 Oct 2023 17:38:56 +0000
Message-ID: <240329.rc1349139983@nixpkgs.nixlore.dev>
In-Reply-To: <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1349139983
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      --replace 'version = "4.9.1"' 'version = "*"' \
> +      --replace 'comtypes = "~=1.1.11"' ' '
> +  '';
> +
> +  meta = with lib; {
> +    description = "A highly efficient, powerful and fast anime scraper";
> +    homepage = "https://github.com/justfoolingaround/animdl";
> +    license = licenses.gpl3Only;

is this a binary? then we can add
```suggestion
    license = licenses.gpl3Only;
    mainProgram = "animdl";
```
or such
