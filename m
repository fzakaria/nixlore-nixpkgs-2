From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Tue, 13 Feb 2024 11:33:29 +0000
Message-ID: <167220.rc1487682301@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc1414745320@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc1414745320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r1487682301
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +  # and any code patching makes this version number dirty.
> +  # Do not modify the git repo in any way!
> +  dontFixCmake = true;
> +
> +  preConfigure = ''
> +    # The following cannot be passed to cmakeFlags directly due
> +    # to variable substitution
> +    cmakeFlags="$cmakeFlags -DYDB_INSTALL_DIR:STRING=$out/dist"

Just write 
```nix
  cmakeFlags = [
    (lib.cmakeOptionType "filepath" "YDB_INSTALL_DIR" "${placeholder "out'}/dist")
  ];
```
