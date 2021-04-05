From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.4.2 -> 4.4.3
Date: Mon, 05 Apr 2021 15:29:00 +0000
Message-ID: <118597.rc607152827@nixpkgs.nixlore.dev>
In-Reply-To: <118597.patch.bfcf7de5d29a@nixpkgs.nixlore.dev>
References: <118597@nixpkgs.nixlore.dev> <118597.patch.bfcf7de5d29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118597#discussion_r607152827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -10,11 +10,15 @@
> [...]
>    src = fetchurl {
> -    url = "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "121fjdv5phx1aqk21vx9k9vsc5k1w8s86gp6pamy2y31r2ph7r8y";
> +    # FIXME: this should unconditionally be `tar.xz` but for 4.4.3 the file was actually `bzip2`
> +    # compressed, rather than `xz` compressed, and nix can't deal with that well.
> +    url = if version == "4.4.3"
> +      then "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.gz"
> +      else "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.xz";

```suggestion
    urls = [
      "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.gz"
      "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.xz"
    ];
```

that is less brittle and might catch such errors in the future.
