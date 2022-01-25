From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdfstudio: added function for creating src url
Date: Tue, 25 Jan 2022 13:44:24 +0000
Message-ID: <156635.rc791724826@nixpkgs.nixlore.dev>
In-Reply-To: <156635.patch.ba3fb8d12b24@nixpkgs.nixlore.dev>
References: <156635@nixpkgs.nixlore.dev> <156635.patch.ba3fb8d12b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156635#discussion_r791724826
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -17,9 +21,7 @@
>        libgccjit #for libstdc++.so.6 and libgomp.so.1
>      ];
>      src = fetchurl {
> -      url = "https://download.qoppa.com/${pname}/v${year}/PDFStudio_v${
> -        builtins.replaceStrings [ "." ] [ "_" ] version
> -        }_linux64.deb";
> +      url = makeurl { pname = pname; year = year; version = version; };

```suggestion
      url = makeurl { inherit pname year version; };
```
