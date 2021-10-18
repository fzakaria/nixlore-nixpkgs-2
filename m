From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 4.2.0
Date: Mon, 18 Oct 2021 19:08:38 +0000
Message-ID: <141822.rc731234913@nixpkgs.nixlore.dev>
In-Reply-To: <141822.patch.e04fe1426161@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev> <141822.patch.e04fe1426161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822#discussion_r731234913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/crater/default.nix b/pkgs/servers/web-apps/crater/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "4.2.0";
> +
> +  src = fetchzip {
> +    url = "https://craterapp.com/downloads/file/${version}";
> +    sha256 = "sha256-7nqr4GtvW5m3qu6LJhulBbe+X7k1Thifa/X2aXFHz3Y=";
> +    postFetch = ''
> +      unzip $downloadedFile -d $out
> +    '';

```suggestion
    name = "crater-${version}.zip";
```

This should solve the issue that the filename is different.
