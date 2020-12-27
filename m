From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl-gsync-demo: init at 2020-12-27
Date: Sun, 27 Dec 2020 15:46:39 +0000
Message-ID: <107730.rc549128062@nixpkgs.nixlore.dev>
In-Reply-To: <107730.patch.2f49e7148b21@nixpkgs.nixlore.dev>
References: <107730@nixpkgs.nixlore.dev> <107730.patch.2f49e7148b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107730#discussion_r549128062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gl-gsync-demo/default.nix b/pkgs/games/gl-gsync-demo/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "gl-gsync-demo";
> +    rev = "0d45648d1af131cb7691008a0165f9464793f95f";
> +    sha256 = "0mj728b0a3sh4624rp8wbzd8s838bvdp5l9ab72p16pkcn3my7z6";
> +  };
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version src;

```suggestion
stdenv.mkDerivation rec {
  pname = "gl-gsync-demo";
  version = "2019-05-20";

  src = fetchFromGitHub {
    owner = "dahenry";
    repo = "gl-gsync-demo";
    rev = "0d45648d1af131cb7691008a0165f9464793f95f";
    sha256 = "0mj728b0a3sh4624rp8wbzd8s838bvdp5l9ab72p16pkcn3my7z6";
  };
```
