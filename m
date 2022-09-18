From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spatialite_tools: enable on darwin, fix cross-compilation
Date: Sun, 18 Sep 2022 13:22:05 +0000
Message-ID: <191706.rc973720635@nixpkgs.nixlore.dev>
In-Reply-To: <191706.rc973710947@nixpkgs.nixlore.dev>
References: <191706@nixpkgs.nixlore.dev> <191706.rc973710947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191706#discussion_r973720635
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialite/default.nix b/pkgs/development/libraries/libspatialite/default.nix
> @@ -49,13 +49,15 @@ stdenv.mkDerivation rec {
> [...]
>    # - check_drop_rename
> -  # - check_get_normal_zoom_extension_load
>    doCheck = false;
>  
> +  preCheck = ''
> +    export LD_LIBRARY_PATH=$(pwd)/src/.libs
> +    export DYLD_LIBRARY_PATH=$(pwd)/src/.libs
> +  '';

Yes, in the future, currently there are 2 failed tests:
```
libspatialite> FAIL: check_virtualtable6
libspatialite> =========================
libspatialite> Unexpected num of rows for test 28: 0.
libspatialite> FAIL: check_drop_rename
libspatialite> =======================
libspatialite> RenameTable "table_1" error: RenameTable exception - error in trigger ISO_metadata_reference_row_id_value_insert: no such column: rowid.
```
I don't think that's something nix specific. I can report it to upstream.
