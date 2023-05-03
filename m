From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddev: init at 1.21.4
Date: Wed, 03 May 2023 22:08:44 +0000
Message-ID: <210579.rc1184341263@nixpkgs.nixlore.dev>
In-Reply-To: <210579.patch.761678716dd1@nixpkgs.nixlore.dev>
References: <210579@nixpkgs.nixlore.dev> <210579.patch.761678716dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210579#discussion_r1184341263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  name = pname;
> +  version = version;
> +  src = fetchFromGitHub {
> +    owner = "ddev";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Wjg0Yxo/ulY6R6hhUMFvNZUSwpXENmAHU7GPbgdw7tw=";
> +  };

```suggestion
stdenv.mkDerivation rec {
  pname = "ddev";
  version = "1.21.6";

  src = fetchFromGitHub {
    owner = "ddev";
    repo = "ddev";
    rev = "v${version}";
    sha256 = "sha256-Wjg0Yxo/ulY6R6hhUMFvNZUSwpXENmAHU7GPbgdw7tw=";
  };

```
