From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Thu, 18 Jan 2024 01:22:28 +0000
Message-ID: <258995.rc1456702745@nixpkgs.nixlore.dev>
In-Reply-To: <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev> <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#discussion_r1456702745
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oreo-cursors-plus/package.nix b/pkgs/by-name/or/oreo-cursors-plus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  fetchFromGitHub,
> +  ruby,
> +  inkscape,
> +  xorg,
> +  cursorsConf ? null, # If set to a string, overwrites contents of './cursors.conf'
> +}:
> +with lib;
> +  stdenv.mkDerivation rec {

I think the `echo "${cursorsConf}"` seems a bit easy to break. What happens if there are newlines? How about we create a new file instead, and overwrite the previous file if there's any content?

```suggestion
let
  newCursorsConf = writeText "oreo-cursors-plus.conf" cursorsConf;
in
  stdenv.mkDerivation rec {
```

Then we can use `cp ${newCursorsConf} ./cursors.conf` later
