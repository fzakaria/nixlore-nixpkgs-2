From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sublime-merge:_update_2033_=E2=86=92_2063_and_a?= =?utf-8?q?dd_libcurl_to_application_library_path?=
Date: Wed, 01 Dec 2021 14:53:29 +0000
Message-ID: <146934.rc760260661@nixpkgs.nixlore.dev>
In-Reply-To: <146934.rc759589289@nixpkgs.nixlore.dev>
References: <146934@nixpkgs.nixlore.dev> <146934.rc759589289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146934#discussion_r760260661
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -17,7 +17,7 @@ let
>    archSha256 = sha256;
>    arch = "x64";
>  
> -  libPath = lib.makeLibraryPath [ xorg.libX11 glib gtk3 cairo pango ];
> +  libPath = lib.makeLibraryPath [ xorg.libX11 glib gtk3 cairo pango curl.out ];

@SuperSandro2000 Did you test it? I was not able to get using "curl" to work, only "curl.out". I'm running NixOS 21.05 and for me the "curl" package resolves to "/nix/store/8gdscs0q835k0mwrvyg5d7lbrkdakcmp-curl-7.79.1-bin" which contains only the curl binaries, whereas "curl.out" resolves to "/nix/store/3m3bh78qlizlywqkqnixqldghyy5lx38-curl-7.79.1" which contains the lib folder and other support files like the shell integrations. Please let me know if there's some better way of getting access to the libcurl libraries, I was not able to find one.
