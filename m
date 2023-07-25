From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Tue, 25 Jul 2023 13:37:12 +0000
Message-ID: <244648.rc1273559949@nixpkgs.nixlore.dev>
In-Reply-To: <244648.rc1271999367@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.rc1271999367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1273559949
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
> @@ -0,0 +1,66 @@
> [...]
> +    #  and pointed to, which is possible with the env var ODBCSYSINI
> +    # We can't put it into /etc/ as it would override other drivers
> +    sed -i -e "s|Driver=.*|Driver=$(ls -1 $out/lib/*.dylib)|" \
> +        $out/odbcinst.ini
> +  '';
> +  fixupPhase = ''
> +    runHook preFixup
> +

Done in [2df48a4](https://github.com/NixOS/nixpkgs/pull/244648/commits/2df48a4dc697ad01a92799e91fddfaba0b504f40)
