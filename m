From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: pin icu to 72, fix timezone issue
Date: Tue, 20 Jun 2023 09:31:08 +0000
Message-ID: <238700.rc1235001169@nixpkgs.nixlore.dev>
In-Reply-To: <238700.patch.549e40bff0d1@nixpkgs.nixlore.dev>
References: <238700@nixpkgs.nixlore.dev> <238700.patch.549e40bff0d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238700#discussion_r1235001169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -440,7 +440,7 @@ buildStdenv.mkDerivation ({
>      freetype
>      glib
>      gtk3
> -    icu
> +    icu72

```suggestion
    # icu73 changed how it follows symlinks which breaks in the firefox sandbox
    # https://bugzilla.mozilla.org/show_bug.cgi?id=1839287
    icu72
```
