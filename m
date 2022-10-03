From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terminus_font: make possible to use variants
Date: Mon, 03 Oct 2022 21:09:37 +0000
Message-ID: <190593.rc986231056@nixpkgs.nixlore.dev>
In-Reply-To: <190593.patch.eb5a46481ce6@nixpkgs.nixlore.dev>
References: <190593@nixpkgs.nixlore.dev> <190593.patch.eb5a46481ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190593#discussion_r986231056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/terminus-font/default.nix b/pkgs/data/fonts/terminus-font/default.nix
> @@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace Makefile --replace 'fc-cache' '#fc-cache'
>      substituteInPlace Makefile --replace 'gzip'     'gzip -n'

```suggestion
    substituteInPlace Makefile \
      --replace 'fc-cache' '#fc-cache' \
      --replace 'gzip' 'gzip -n'
```
