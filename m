From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Fri, 01 Jul 2022 11:17:09 +0000
Message-ID: <178813.rc911871796@nixpkgs.nixlore.dev>
In-Reply-To: <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911871796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    '';
> +    homepage = "https://www.ej-technologies.com/products/jprofiler/overview.html";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ catap ];
> +  };
> +
> +  src = fetchurl (if stdenv.isLinux then {
> +    url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_linux_${builtins.replaceStrings ["."] ["_"]  version}.tar.gz";

Please use lib.replaceStrings
