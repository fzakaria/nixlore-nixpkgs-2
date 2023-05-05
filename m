From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmove: init at 1.2
Date: Fri, 05 May 2023 10:50:15 +0000
Message-ID: <229453.rc1185953546@nixpkgs.nixlore.dev>
In-Reply-To: <229453.patch.9839666856f3@nixpkgs.nixlore.dev>
References: <229453@nixpkgs.nixlore.dev> <229453.patch.9839666856f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229453#discussion_r1185953546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/proxmove/default.nix b/pkgs/tools/admin/proxmove/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-8xzsmQsogoMrdpf8+mVZRWPGQt9BO0dBT0aKt7ygUe4=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    proxmoxer
> +  ];
> +
> +  doInstallCheck = true;

`doCheck` in `buildPython*` maps to `doInstallCheck` in a standard derivation, and defaults to `true` already.
