From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keet: init at 1.2.1
Date: Wed, 04 Jan 2023 02:49:13 +0000
Message-ID: <208507.rc1061098622@nixpkgs.nixlore.dev>
In-Reply-To: <208507.patch.314dc9e82281@nixpkgs.nixlore.dev>
References: <208507@nixpkgs.nixlore.dev> <208507.patch.314dc9e82281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208507#discussion_r1061098622
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/keet/default.nix b/pkgs/applications/networking/instant-messengers/keet/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://keet.io/downloads/${version}/Keet.AppImage";
> +    sha256 = "1f76ccfa16719a24f6d84b88e5ca49fab1c372de309ce74393461903c5c49d98";
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +in appimageTools.wrapType2 {

prefer `rec`
```suggestion
in appimageTools.wrapType2 rec {
  pname = "keet";
  version = "1.2.1";

  src = fetchurl {
    url = "https://keet.io/downloads/${version}/Keet.AppImage";
    hash = "sha256-H3bM+hZxmiT22EuI5cpJ+rHDct4wnOdDk0YZA8XEnZg=";
  };
```
