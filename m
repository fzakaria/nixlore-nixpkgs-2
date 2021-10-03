From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.LaTeXML: 0.8.5 -> 0.8.6
Date: Sun, 03 Oct 2021 00:15:18 +0000
Message-ID: <140173.rc720745776@nixpkgs.nixlore.dev>
In-Reply-To: <140173.patch.8f705587c5af@nixpkgs.nixlore.dev>
References: <140173@nixpkgs.nixlore.dev> <140173.patch.8f705587c5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140173#discussion_r720745776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11353,15 +11353,15 @@ let
> [...]
> +      sha256 = "1ccvdq7asxq6iw8x8ihwf5xs2mp7fkwm467xy7g8spkznr8wcacm";
>      };
>      outputs = [ "out" "tex" ];
> -    propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent ImageMagick PodParser TextUnidecode XMLLibXSLT ];
> -    preCheck = ''
> -      rm t/931_epub.t # epub test fails
> +    propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageMagick ImageSize JSONXS LWP ParseRecDescent PodParser TextUnidecode XMLLibXSLT ];
> +    preCheck = /* epub test fails: File::Temp considers /build insecure */ ''

```suggestion
    preCheck = ''
      # epub test fails: File::Temp considers /build insecure
```
