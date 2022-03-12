From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] QtRvSim: init at 0.9.1
Date: Sat, 12 Mar 2022 22:38:58 +0000
Message-ID: <163128.rc825359742@nixpkgs.nixlore.dev>
In-Reply-To: <163128.patch.998540aa8db8@nixpkgs.nixlore.dev>
References: <163128@nixpkgs.nixlore.dev> <163128.patch.998540aa8db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163128#discussion_r825359742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/computer-architecture/qtrvsim/default.nix b/pkgs/applications/science/computer-architecture/qtrvsim/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "cvut";
> +    repo = "qtrvsim";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "AOksVS0drIBnK4RCxZw40yVxf4E8GjG9kU0rIZsY9gA=";
> +  };
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +  buildInputs = [ qtbase ];
> +  meta = with lib; {

```suggestion
{ lib, stdenv, fetchFromGitHub, cmake, wrapQtAppsHook, qtbase }:

stdenv.mkDerivation rec {
  pname = "QtRVSim";
  version = "0.9.1";

  src = fetchFromGitHub {
    owner = "cvut";
    repo = "qtrvsim";
    rev = "refs/tags/v${version}";
    sha256 = "AOksVS0drIBnK4RCxZw40yVxf4E8GjG9kU0rIZsY9gA=";
  };

  nativeBuildInputs = [ cmake wrapQtAppsHook ];

  buildInputs = [ qtbase ];

  meta = with lib; {
```
