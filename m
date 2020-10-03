From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flat-remix-gtk: init at 20201129
Date: Sat, 03 Oct 2020 13:51:08 +0000
Message-ID: <98637.rc499149556@nixpkgs.nixlore.dev>
In-Reply-To: <98637.patch.aff74ae7bb9f@nixpkgs.nixlore.dev>
References: <98637@nixpkgs.nixlore.dev> <98637.patch.aff74ae7bb9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98637#discussion_r499149556
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/flat-remix-gtk/default.nix b/pkgs/data/themes/flat-remix-gtk/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "daniruiz";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "04hv8b512ldjrn4gigna24gdf3finm7j98995npm7lyhnfc4smgf";
> +  };
> +

[The gtk2 theme uses the murrine engine](https://github.com/daniruiz/flat-remix-gtk/blob/master/Flat-Remix-GTK-Blue/gtk-2.0/main.rc#L2220). Add the dependence:
```
  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
```
