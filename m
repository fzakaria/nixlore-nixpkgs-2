From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] kotlin-language-server: init at 0.7.0
Date: Thu, 26 Nov 2020 01:25:21 +0000
Message-ID: <103865.rc530721714@nixpkgs.nixlore.dev>
In-Reply-To: <103865.r538935414@nixpkgs.nixlore.dev>
References: <103865@nixpkgs.nixlore.dev> <103865.r538935414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103865#discussion_r530721714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation {
> +    pname = "kotlin-language-server";
> +    version = "0.7.0";
> +
> +    src = fetchzip {
> +        url = "https://github.com/fwcd/kotlin-language-server/releases/download/0.7.0/server.zip";
> +        sha256 = "1nsfird6mxzi2cx6k2dlvlsn3ipdf4l1grd4iwz42y3ihm8drgpa";
> +    };

```suggestion
stdenv.mkDerivation rec {
    pname = "kotlin-language-server";
    version = "0.7.0";

    src = fetchzip {
        url = "https://github.com/fwcd/kotlin-language-server/releases/download/${version}/server.zip";
        sha256 = "1nsfird6mxzi2cx6k2dlvlsn3ipdf4l1grd4iwz42y3ihm8drgpa";
    };
```
