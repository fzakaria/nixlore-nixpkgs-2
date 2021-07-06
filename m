From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yandex-browser: init at 21.5.3.753-1
Date: Tue, 06 Jul 2021 00:13:54 +0000
Message-ID: <128940.rc664162705@nixpkgs.nixlore.dev>
In-Reply-To: <128940.patch.d287b044bc2a@nixpkgs.nixlore.dev>
References: <128940@nixpkgs.nixlore.dev> <128940.patch.d287b044bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128940#discussion_r664162705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "yandex-browser";
> +  version = "21.5.3.753-1";
> +
> +  src = fetchurl {
> +    url = "${mirror}/${pname}/${pname}_${version}_amd64.deb";

```suggestion
stdenv.mkDerivation rec {
  pname = "yandex-browser";
  version = "21.5.3.753-1";

  src = fetchurl {
    url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}/${pname}_${version}_amd64.deb";
```
