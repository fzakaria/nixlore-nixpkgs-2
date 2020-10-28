From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piglit: init at unstable-2020-10-28
Date: Wed, 28 Oct 2020 15:41:38 +0000
Message-ID: <101941.rc513549251@nixpkgs.nixlore.dev>
In-Reply-To: <101941.patch.156fe5442ef5@nixpkgs.nixlore.dev>
References: <101941@nixpkgs.nixlore.dev> <101941.patch.156fe5442ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101941#discussion_r513549251
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/waffle/default.nix b/pkgs/development/libraries/waffle/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, libX11
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "waffle";
> +  version = "1.6.1";
> +
> +  src = fetchurl {

It's better to use `fetchFromGitLab`:
```nix
  src = fetchFromGitLab {
    domain = "gitlab.freedesktop.org";
    owner = "mesa";
    repo = "waffle";
    rev = "v${version}";
    sha256 = "0s8gislmhccfa04zsj1yqk97lscbbnmxirr2zm4q3p8ybmpfhpqr";
  };
```
