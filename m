From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.LaTeXML: use host perl and reenable tests except for epub
Date: Tue, 01 Sep 2020 07:45:16 +0000
Message-ID: <95812.rc480932779@nixpkgs.nixlore.dev>
In-Reply-To: <95812.patch.8b11b5083080@nixpkgs.nixlore.dev>
References: <95812@nixpkgs.nixlore.dev> <95812.patch.8b11b5083080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95812#discussion_r480932779
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10400,6 +10400,9 @@ let
>      };
>      propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent TextUnidecode URI XMLLibXML XMLLibXSLT shortenPerlShebang ];
>      doCheck = false;  # epub test fails
> +    postPatch = ''
> +      patchShebangs --host bin

Is `--host` necessary?

```suggestion
      patchShebangs bin
```
