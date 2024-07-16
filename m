From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Tue, 16 Jul 2024 12:38:37 +0000
Message-ID: <253034.rc1679316305@nixpkgs.nixlore.dev>
In-Reply-To: <253034.patch.d6f1141c09a7@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev> <253034.patch.d6f1141c09a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#discussion_r1679316305
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  src = requireFile {
> +    name = "Dungeondraft-${version}-Linux64.deb";
> +    url = "https://dungeondraft.net/";
> +    hash = "sha256-rvBhmAXotx6o9K8DM9ucyVIDMVGn3N50ag7jQ+I/VSE=";
> +  };

Consider using `stdenv.mkDerivation (finalAttrs` instead of `rec` here, as it's more idiomatic
```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "dungeondraft";
  version = "1.1.0.3";

  nativeBuildInputs = [ makeWrapper ];

  src = requireFile {
    name = "Dungeondraft-${finalAttrs.version}-Linux64.deb";
    url = "https://dungeondraft.net/";
    hash = "sha256-rvBhmAXotx6o9K8DM9ucyVIDMVGn3N50ag7jQ+I/VSE=";
  };
```

other attributes would that are currently workng through `rec` would also need to be prefixed with `finalAttrs.`
