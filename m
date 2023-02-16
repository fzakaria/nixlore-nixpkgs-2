From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.4.1
Date: Thu, 16 Feb 2023 23:34:26 +0000
Message-ID: <216037.rc1109129479@nixpkgs.nixlore.dev>
In-Reply-To: <216037.rc1109012529@nixpkgs.nixlore.dev>
References: <216037@nixpkgs.nixlore.dev> <216037.rc1109012529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216037#discussion_r1109129479
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  pkgConfig.sqlite3.postInstall = ''
> +    export CPPFLAGS="-I${nodejs}/include/node"
> +    ${nodePackages.node-pre-gyp}/bin/node-pre-gyp install --prefer-offline --build-from-source --python=${python3}/bin/python --nodedir=${nodejs}/include/node
> +  '';
> +
> +  pkgConfig.bcrypt.postInstall = ''
> +    export CPPFLAGS="-I${nodejs}/include/node"
> +    ${nodePackages.node-pre-gyp}/bin/node-pre-gyp install --prefer-offline --build-from-source --python=${python3}/bin/python --nodedir=${nodejs}/include/node

This is the fix for the error in https://github.com/NixOS/nixpkgs/pull/200599. Is there a way to make it cross-friendlier?
