From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dc3dd: init at 7.3.0
Date: Mon, 13 Mar 2023 19:42:25 +0000
Message-ID: <220975.rc1134539730@nixpkgs.nixlore.dev>
In-Reply-To: <220975.patch.23aa3a24fd5f@nixpkgs.nixlore.dev>
References: <220975@nixpkgs.nixlore.dev> <220975.patch.23aa3a24fd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220975#discussion_r1134539730
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dc3dd/default.nix b/pkgs/tools/system/dc3dd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  "--infodir=$info/share/info"
> +  ] ++ (if stdenv.isDarwin then ["gl_cv_func_stpncpy=yes"] else []);
> +  meta = with lib; {
> +    description = "A patch to the GNU dd program, this version has several features intended for forensic acquisition of data.";
> +
> +    homepage = "https://sourceforge.net/projects/dc3dd/";
> +
> +    license = licenses.gpl3;

The file headers contain `...either version 3 of the License, or (at your option) any later version.`.

```suggestion
    license = licenses.gpl3Plus;
```
