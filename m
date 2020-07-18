From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gama: init at 2.09
Date: Sat, 18 Jul 2020 17:36:18 +0000
Message-ID: <93406.rc456811257@nixpkgs.nixlore.dev>
In-Reply-To: <93406.patch.9eccd6417a27@nixpkgs.nixlore.dev>
References: <93406@nixpkgs.nixlore.dev> <93406.patch.9eccd6417a27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93406#discussion_r456811257
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/geometry/gama/default.nix b/pkgs/applications/science/geometry/gama/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  checkInputs = [ octave libxml2 ];
> +  doCheck = true;
> +
> +  meta = with lib ; {
> +    description = "Tools for adjustment of geodetic networks";
> +    homepage = "https://www.gnu.org/software/gama/";
> +    license = licenses.gpl3;

The source code has the *or later* wording, so this should probably be:

```suggestion
    license = licenses.gpl3Plus;
```
