From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expidus.file-manager: init at 0.1.2
Date: Wed, 14 Jun 2023 13:18:05 +0000
Message-ID: <237660.rc1229606816@nixpkgs.nixlore.dev>
In-Reply-To: <237660.rc1229593909@nixpkgs.nixlore.dev>
References: <237660@nixpkgs.nixlore.dev> <237660.rc1229593909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237660#discussion_r1229606816
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/expidus/file-manager/default.nix b/pkgs/desktops/expidus/file-manager/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  depsListFile = ./deps.json;
> +  vendorHash = "sha256-mPGrpMUguM9XAYWH8lBQuytxZ3J0gS2XOMPkKyFMLbc=";
> +
> +  postInstall = ''
> +    rm $out/bin/file_manager
> +    ln -s $out/app/file_manager $out/bin/expidus-file-manager

Actually, that keeps 2 executables which that shouldn't be done.
```
$ ls result/bin
expidus-file-manager  file_manager
```
