From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Tue, 26 Sep 2023 10:36:05 +0000
Message-ID: <189950.rc1337002904@nixpkgs.nixlore.dev>
In-Reply-To: <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1337002904
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pywb/default.nix b/pkgs/tools/misc/pywb/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "jinja2<3.0.0" "jinja2" \
> +      --replace "redis<3.0" "redis" \
> +      --replace "markupsafe<2.1.0" "markupsafe" \
> +      --replace "fakeredis<1.0" "fakeredis" \
> +      --replace "gevent==21.12.0" "gevent"
> +  '';

```suggestion
  nativeBuildInputs = with python3.pkgs; [
    pythonRelaxDepsHook
  ];
  
  pythonRelaxDeps = [
    "jinja2"
    "redis"
    "markupsafe"
    "fakeredis"
    "gevent"
  ];
```
