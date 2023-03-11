From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Sat, 11 Mar 2023 20:05:22 +0000
Message-ID: <212930.rc1133141428@nixpkgs.nixlore.dev>
In-Reply-To: <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1133141428
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchbittorrent/default.nix b/pkgs/build-support/fetchbittorrent/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +}
> +''
> +  export CURL_CA_BUNDLE="${cacert}/etc/ca-bundle.crt"
> +  export HOME=$TMP
> +  export downloadedDirectory=$out/downloadedDirectory
> +  mkdir -p $downloadedDirectory
> +  mkdir -p $HOME/.config/transmission
> +  cp ${jsonConfig} $HOME/.config/transmission/settings.json

```suggestion
  cp ${jsonConfig} "$HOME"/.config/transmission/settings.json
```

Quoted $HOME in case it has spaces in it
