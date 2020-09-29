From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paco: init at 1.0
Date: Tue, 29 Sep 2020 17:57:09 +0000
Message-ID: <98946.rc496932501@nixpkgs.nixlore.dev>
In-Reply-To: <98946.patch.2dc68c3e768d@nixpkgs.nixlore.dev>
References: <98946@nixpkgs.nixlore.dev> <98946.patch.2dc68c3e768d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98946#discussion_r496932501
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/paco/default.nix b/pkgs/development/compilers/paco/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildGoPackage rec {
> +  pname = "paco";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "pacolang";
> +    repo = "paco";
> +    rev = "5d5c7d3c13558afa6428b5ee2c7a9b80c69e56de";

```suggestion
    rev = "v${version}";
```

When the project uses tags to mark releases, we prefer to use them as `rev` attribute here, instead of raw MD5 git commit strings. It helps parameterize the expression (and subsequent updates).

Sorry, I didn't notice that before.
