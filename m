From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl-gsync-demo: init at 2020-12-27
Date: Thu, 07 Jan 2021 16:18:19 +0000
Message-ID: <107730.rc553431318@nixpkgs.nixlore.dev>
In-Reply-To: <107730.patch.2f49e7148b21@nixpkgs.nixlore.dev>
References: <107730@nixpkgs.nixlore.dev> <107730.patch.2f49e7148b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107730#discussion_r553431318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gl-gsync-demo/default.nix b/pkgs/games/gl-gsync-demo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "gl-gsync-demo";
> +    rev = "4fd963a8ad880dc2d846394c8c80b2091a119591";
> +    sha256 = "1innsmpsd9n9ih80v16rhj2ijrl28jd7x6a4jmxdirba7mjibm8d";
> +  };
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version src;

```suggestion
stdenv.mkDerivation rec {
  pname = "gl-gsync-demo";
  version = "2020-12-27";
  
  src = fetchFromGitHub {
    owner = "dahenry";
    repo = "gl-gsync-demo";
    rev = "4fd963a8ad880dc2d846394c8c80b2091a119591";
    sha256 = "1innsmpsd9n9ih80v16rhj2ijrl28jd7x6a4jmxdirba7mjibm8d";
  };
```
