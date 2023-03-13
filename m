From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dc3dd: init at 7.3.0
Date: Mon, 13 Mar 2023 19:42:16 +0000
Message-ID: <220975.rc1134539606@nixpkgs.nixlore.dev>
In-Reply-To: <220975.patch.23aa3a24fd5f@nixpkgs.nixlore.dev>
References: <220975@nixpkgs.nixlore.dev> <220975.patch.23aa3a24fd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220975#discussion_r1134539606
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dc3dd/default.nix b/pkgs/tools/system/dc3dd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "pYr9A9444yC0nYDOf9oDGqgzgQ5Qgtt+J4M7J35HpQg=";
> +  };
> +  preConfigure = "chmod +x ./configure";
> +  configureFlags = [
> +  "--infodir=$info/share/info"
> +  ] ++ (if stdenv.isDarwin then ["gl_cv_func_stpncpy=yes"] else []);
> +  meta = with lib; {
> +    description = "A patch to the GNU dd program, this version has several features intended for forensic acquisition of data.";

```suggestion
  meta = with lib; {
    description = "Tool for forensic acquisition of data";
```
