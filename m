From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.4.1
Date: Thu, 08 Sep 2022 09:46:28 +0000
Message-ID: <190218.c1240482469@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218#issuecomment-1240482469
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, doesn't work.
```
zrythm-Message: 11:46:03.242: (zrythm_app_startup:955): Starting up...
zrythm-Message: 11:46:03.250: (localization_init:278): preferred lang: 'Deutsch' (de)
zrythm-Message: 11:46:03.265: (localization_init:303): setting locale to de_AT.utf8 (found de_AT.utf8)
zrythm-Message: 11:46:03.270: (plugin_settings_new:654): Plugin settings file at /home/zseri/.local/share/zrythm/plugin-settings.yaml does not exist
zrythm-Message: 11:46:03.270: (user_shortcuts_new:75): User shortcuts file at /home/zseri/.local/share/zrythm/shortcuts.yaml does not exist
zrythm-Message: 11:46:03.270: (object_utils_new:180): object_utils_new: Creating object utils...
zrythm-Message: 11:46:04.089: (create_and_load_lilv_word:191): Creating Lilv World...
Segmentation fault (core dumped)
```

Backtrace:
```
#0  0x00007f84077e31fe in zix_hash_new () from /nix/store/cn7vx6in0zkal62aiw2700f4pg64wb3v-zix-unstable-2022-09-08/lib/libzix-0.so.0
#1  0x00007f8405c2c417 in sord_world_new () from /nix/store/izczm1gjcmcgxfr1510d2d735zbwrdl2-sord-unstable-2021-01-12/lib/libsord-0.so.0
#2  0x00007f8407b97179 in lilv_world_new () from /nix/store/ija9h40mxq2ih6nlkajzvypv80wmyp71-lilv-0.24.12/lib/liblilv-0.so.0
#3  0x0000000000513132 in create_and_load_lilv_word (self=0x2c132290) at ../src/plugins/plugin_manager.c:192
#4  plugin_manager_new () at ../src/plugins/plugin_manager.c:411
#5  0x0000000000533b92 in zrythm_new (exe_path=exe_path@entry=0xe49c90 "/nix/store/ik39pl53fq2zmizchszj00sxr7j6nldi-zrythm-1.0.0-beta.3.4.1/bin/.zrythm-wrapped", have_ui=have_ui@entry=true, testing=testing@entry=false, 
    optimized_dsp=optimized_dsp@entry=true) at ../src/zrythm.c:741
#6  0x0000000000478492 in zrythm_app_startup (app=0xe46ec0) at ../src/zrythm_app.c:978
#7  0x00007f84089bd7d9 in _g_closure_invoke_va () from /nix/store/3pnmicvvs0wn7biik3nrvwc6fvzbygdd-glib-2.73.3/lib/libgobject-2.0.so.0
#8  0x00007f84089d75dd in g_signal_emit_valist () from /nix/store/3pnmicvvs0wn7biik3nrvwc6fvzbygdd-glib-2.73.3/lib/libgobject-2.0.so.0
#9  0x00007f84089d78df in g_signal_emit () from /nix/store/3pnmicvvs0wn7biik3nrvwc6fvzbygdd-glib-2.73.3/lib/libgobject-2.0.so.0
#10 0x00007f8408af38d2 in g_application_register () from /nix/store/3pnmicvvs0wn7biik3nrvwc6fvzbygdd-glib-2.73.3/lib/libgio-2.0.so.0
#11 0x00007f8408af3caa in g_application_real_local_command_line () from /nix/store/3pnmicvvs0wn7biik3nrvwc6fvzbygdd-glib-2.73.3/lib/libgio-2.0.so.0
#12 0x00007f8408af3fee in g_application_run () from /nix/store/3pnmicvvs0wn7biik3nrvwc6fvzbygdd-glib-2.73.3/lib/libgio-2.0.so.0
#13 0x000000000046b08c in main (argc=1, argv=0x7ffc66b85c68) at ../src/main.c:22
```
