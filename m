From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendetex: init at 2.8.9
Date: Sun, 23 Apr 2023 21:18:29 +0000
Message-ID: <227814.rc1174654007@nixpkgs.nixlore.dev>
In-Reply-To: <227814.rc1174626157@nixpkgs.nixlore.dev>
References: <227814@nixpkgs.nixlore.dev> <227814.rc1174626157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227814#discussion_r1174654007
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/opendetex/default.nix b/pkgs/tools/typesetting/tex/opendetex/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pkubowicz/opendetex";
> +    description = "Improved version of Detex - tool for extracting plain text from TeX and LaTeX sources";
> +    license = licenses.ncsa;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.all;
> +    mainProgram = "detex";

maybe add `priority = -1;` here. If someone installs texlive and opendetex into the same profile, they will almost certainly want detex to be from opendetex.
