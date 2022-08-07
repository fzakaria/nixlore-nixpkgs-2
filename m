From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listmonk: init at 2.2.0
Date: Sun, 07 Aug 2022 09:14:01 +0000
Message-ID: <185320.rc939634808@nixpkgs.nixlore.dev>
In-Reply-To: <185320.patch.b6fcfe826ce8@nixpkgs.nixlore.dev>
References: <185320@nixpkgs.nixlore.dev> <185320.patch.b6fcfe826ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185320#discussion_r939634808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/frontend.nix b/pkgs/servers/mail/listmonk/frontend.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doDist = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "knadh";
> +    repo = "listmonk";
> +    rev = "v${version}";
> +    sha256 = "sha256-dtIM0dkr8y+GbyCqrBlR5VRq6qMiZdmQyFvIoVY1eUg=";
> +  };

```suggestion
  pname = "listmonk-frontend";
  version = "2.2.0";

  src = fetchFromGitHub {
    owner = "knadh";
    repo = "listmonk";
    rev = "v${version}";
    sha256 = "sha256-dtIM0dkr8y+GbyCqrBlR5VRq6qMiZdmQyFvIoVY1eUg=";
  };

  packageJSON = ./package.json;
  yarnLock = ./yarn.lock;
  yarnNix = ./yarn.nix;

  installPhase = ''
    cd deps/listmonk-frontend/frontend
    npm run build

    mv dist $out
  '';

  doDist = false;

```
