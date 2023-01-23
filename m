From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Mon, 23 Jan 2023 22:34:45 +0000
Message-ID: <176140.rc1084640820@nixpkgs.nixlore.dev>
In-Reply-To: <176140.patch.4cd69118d130@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev> <176140.patch.4cd69118d130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#discussion_r1084640820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinyxml-2/default.nix b/pkgs/development/libraries/tinyxml-2/default.nix
> @@ -2,17 +2,25 @@
> [...]
>  
> +  cmakeFlags = [
> +    # the cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR correctly
> +    # (setting it to an absolute path causes include files to go to $out/$out/include,
> +    #  because the absolute path is interpreted with root at $out).
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +  ];

Ideally this should be fixed upstream but thats also alright.
