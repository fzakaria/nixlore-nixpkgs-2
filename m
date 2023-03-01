From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 1.7.3 -> 2.0.1
Date: Wed, 01 Mar 2023 11:32:01 +0000
Message-ID: <186698.c1449954078@nixpkgs.nixlore.dev>
In-Reply-To: <186698@nixpkgs.nixlore.dev>
References: <186698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186698#issuecomment-1449954078
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still thinking of improving the checks, in particular:

> found 2.0.1 with grep in /nix/store/gkprmnpqlfa7d64zm3dc40iwr1q72ch0-geeqie-2.0.1

I've looked in my derivation of the old 2.0.1 build, and all occurrences of 2.0.1 are actually the output path (only file with a match):
```
$ strings  /nix/store/wq054q6f4qypsn178z85zzgnrw9fff9q-geeqie-2.0.1/bin/geeqie | grep 2.0.1
/nix/store/wq054q6f4qypsn178z85zzgnrw9fff9q-geeqie-2.0.1/share
/nix/store/wq054q6f4qypsn178z85zzgnrw9fff9q-geeqie-2.0.1/bin/.geeqie-wrapped
makeCWrapper '/nix/store/wq054q6f4qypsn178z85zzgnrw9fff9q-geeqie-2.0.1/bin/.geeqie-wrapped' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/wq054q6f4qypsn178z85zzgnrw9fff9q-geeqie-2.0.1/share' \
```
Would it make sense to change the grep from '2.0.1' to something that doesn't include the path itself, this can be done with negative lookahead e.g. with ripgrep this won't match:
```
$ rg -a  --pcre2 -uuu '^(?!.*wq054q6f4qypsn178z85zzgnrw9fff9q-geeqie-).*2\.0\.1' /nix/store/wq054q6f4qypsn178z85zzgnrw9fff9q-geeqie-2.0.1/; echo $?
1
```
But it'll work on a the new build:
```
$ rg -a  --pcre2 -uuu '^(?!.*z9l2xakz7cgw6yfh83nh542pvc0g4rkq-geeqie-).*2\.0\.1' /nix/store/z9l2xakz7cgw6yfh83nh542pvc0g4rkq-geeqie-2.0.1/; echo $?
/nix/store/z9l2xakz7cgw6yfh83nh542pvc0g4rkq-geeqie-2.0.1/share/metainfo/org.geeqie.Geeqie.appdata.xml
36:    <release version="v2.0.1" date="2022-08-12"/>

/nix/store/z9l2xakz7cgw6yfh83nh542pvc0g4rkq-geeqie-2.0.1/bin/.geeqie-wrapped
2276:Exif.Image.DateTime%d:%d:%d %d:%d:%dExit Geeqie Cache MaintenanceBackground cache maintenancebackground_cache_maintenancegtk-closeS_tartFolder:Select folderCreate sim. filescreate_sim_filesgtk-stopCreate sim. files recursivelyclick start to beginCreate thumbnailscreate_thumbnailsInclude subfoldersgtk-clearClearing thumbnails...Removing old thumbnails...standard_maintenanceGuideReferenceManagement.htmlInvalid folder%s --cache-maintenance "%s"running...normallargefail/geeqie-2.0.1Location: %sstoppedfailed to delete:%s
2438:ף�����Q������S㥛��$��?;�O��n�?333333�?�C�l���?�v��/�?�?�I
                                                              +��?j�t����I
                                                                          +�������Mb`�{�G�z����~j�t������Mb����x�&1�?�rh��|�?;�O��n�����Q����$���{�G�zt�;�O��n��!�rh����V-���?pixbuf_renderer_scrollpixbuf_renderer_get_tilespixbuf_renderer_set_tiles_sizepixbuf_renderer_set_tilespr_source_tile_newpixbuf_renderer_set_colorpixbuf_renderer_get_parentpixbuf_renderer_set_parent@�@@@���A`��"�?bX9���?�v��/�?�i�i@Geeqie 2.0.1tEXt::SoftwareError saving png file: %s
0
```
@ryantm would this make sense to implement in your upgrade script?
