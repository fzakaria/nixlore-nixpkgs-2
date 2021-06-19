From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sat, 19 Jun 2021 23:17:13 +0000
Message-ID: <127489.rc654851524@nixpkgs.nixlore.dev>
In-Reply-To: <127489.rc654839971@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.rc654839971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r654851524
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
> @@ -36,7 +36,7 @@ See https://tug.org/texlive/acquire-mirror.html for instructions.
>  
>  ```bash
>  curl -L http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/tlpkg/texlive.tlpdb.xz \
> -         | xzcat | uniq -u | sed -rn -f ./tl2nix.sed > ./pkgs.nix
> +         | xzcat | uniq | sed -rn -f ./tl2nix.sed | uniq > ./pkgs.nix

```
# nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/0747387223edf1aa5beaedf48983471315d95e16.tar.gz --pure -p coreutils curl gnused --run 'curl -L http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2021/texlive-20210325-tlpdb-full.tar.gz | zcat | uniq | sed -rn -f ./tl2nix.sed | tail'
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3020k  100 3020k    0     0  2436k      0  0:00:01  0:00:01 --:--:-- 2436k
"zztex" = {
  revision = 55862;
  stripPrefix = 0;
  sha512.run = "eb325564ee9e001e0e5ff79b6e3cc9f22f5b9b100ef021552f54953802edbce1e4b1295ff4590832f959386db7a63aaf8e31dc2d61b38e5c8a140082ca423e83";
  sha512.doc = "bd2a3a42b62da61db572058b4731161425545374584a575607f11bb2302aa2ce900b694aaf06562f4c9eb9046c80c4fbf5b50233f6d0526fac787c213070d542";
  hasRunfiles = true;
  version = "17.7";
};
};
}
# git rev-parse HEAD
2774d11edab964828bb957c7afc4598fb8d4fa9f
```
If this is not caused by your PR, then no need to fix it here.
