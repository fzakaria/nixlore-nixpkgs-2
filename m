From: "flintflump" <flintflump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews: Crashes in GNOME
Date: Mon, 12 Dec 2022 16:07:31 +0000
Message-ID: <140853.c1346800187@nixpkgs.nixlore.dev>
In-Reply-To: <140853@nixpkgs.nixlore.dev>
References: <140853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140853#issuecomment-1346800187
X-GitHub-Login: flintflump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your time. I tried to investigate this issue further based on your comments.

With `bt`, I got the following backtrace:

```
(gdb) bt
#0  0x00007fc96fa30dcf in g_log_structured_array () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libglib-2.0.so.0
#1  0x00007fc96fa311e5 in g_log_default_handler () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libglib-2.0.so.0
#2  0x00007fc96fa3143d in g_logv () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libglib-2.0.so.0
#3  0x00007fc96fa3171f in g_log () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libglib-2.0.so.0
#4  0x00007fc96fc6ce6e in g_settings_set_property () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libgio-2.0.so.0
#5  0x00007fc96fb2aa37 in object_set_property () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libgobject-2.0.so.0
#6  0x00007fc96fb2b328 in g_object_new_internal () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libgobject-2.0.so.0
#7  0x00007fc96fb2cec1 in g_object_new_valist () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libgobject-2.0.so.0
#8  0x00007fc96fb2d4e9 in g_object_new () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libgobject-2.0.so.0
#9  0x00007fc957740a98 in e_util_ref_settings () from /nix/store/4h373hv5scj8477jr8q8x1h3f1gfvlcv-evolution-3.46.1/lib/evolution/libevolution-util.so
#10 0x00007fc95795a928 in calendar_config_get_icaltimezone () from /nix/store/4h373hv5scj8477jr8q8x1h3f1gfvlcv-evolution-3.46.1/lib/evolution/libevolution-calendar.so
#11 0x00007fc9547d6ef5 in ecb_ews_get_items_sync () from /nix/store/wrsx33c06wfip49hph5d21vx1ijkp53x-evolution-ews-3.46.1/lib/evolution-data-server/calendar-backends/libecalbackendews.so
#12 0x00007fc9547d780e in ecb_ews_fetch_items_sync () from /nix/store/wrsx33c06wfip49hph5d21vx1ijkp53x-evolution-ews-3.46.1/lib/evolution-data-server/calendar-backends/libecalbackendews.so
#13 0x00007fc9547d8498 in ecb_ews_get_changes_sync () from /nix/store/wrsx33c06wfip49hph5d21vx1ijkp53x-evolution-ews-3.46.1/lib/evolution-data-server/calendar-backends/libecalbackendews.so
#14 0x00007fc96fe92a3a in e_cal_meta_backend_get_changes_sync () from /nix/store/6b9fl3is7817l38wm7faz7q9i8ylyg0k-evolution-data-server-3.46.1/lib/libedata-cal-2.0.so.2
#15 0x00007fc96fe97cb7 in ecmb_refresh_internal_sync () from /nix/store/6b9fl3is7817l38wm7faz7q9i8ylyg0k-evolution-data-server-3.46.1/lib/libedata-cal-2.0.so.2
#16 0x00007fc96fe7abd5 in cal_backend_dispatch_thread () from /nix/store/6b9fl3is7817l38wm7faz7q9i8ylyg0k-evolution-data-server-3.46.1/lib/libedata-cal-2.0.so.2
#17 0x00007fc96fa551b4 in g_thread_pool_thread_proxy () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libglib-2.0.so.0
#18 0x00007fc96fa548cd in g_thread_proxy () from /nix/store/mxn46y68rsmx83qcraivfx2fmzx4aqc4-glib-2.74.1/lib/libglib-2.0.so.0
#19 0x00007fc96b909e86 in start_thread () from /nix/store/hsk71z8admvgykn7vzjy11dfnar9f4r1-glibc-2.35-163/lib/libc.so.6
#20 0x00007fc96b990c60 in clone3 () from /nix/store/hsk71z8admvgykn7vzjy11dfnar9f4r1-glibc-2.35-163/lib/libc.so.6
```

The last mention of ews is in `#9` with `ecb_ews_get_items_sync` which is defined in https://gitlab.gnome.org/GNOME/evolution-ews/-/blob/6d474c1d083afdd4d675bef50748f068b2d171d1/src/EWS/calendar/e-cal-backend-ews.c#L1272 .

The next step in the back trace is `calendar_config_get_icaltimezone` which seems to come from `ecb_ews_item_to_component_sync` (https://gitlab.gnome.org/GNOME/evolution-ews/-/blob/6d474c1d083afdd4d675bef50748f068b2d171d1/src/EWS/calendar/e-cal-backend-ews.c#L555) which in turn is called in `ecb_ews_get_items_sync` (https://gitlab.gnome.org/GNOME/evolution-ews/-/blob/6d474c1d083afdd4d675bef50748f068b2d171d1/src/EWS/calendar/e-cal-backend-ews.c#L1272).

The call to `calendar_config_get_icaltimezone` from `libevolution-calendar.so` might be an error in ews since there is a seemingly equivalent function `ews_get_configured_icaltimezone` (see https://gitlab.gnome.org/GNOME/evolution-ews/-/blob/6d474c1d083afdd4d675bef50748f068b2d171d1/src/EWS/common/e-ews-calendar-utils.c#L407) in ews which I would guess should be used there.

`ews_get_configured_icaltimezone` is patched with the auto generated patch. I'm not sure if `calendar_config_get_icaltimezone` from evolution is patched, but my guess would be that it isn't?

I hope that helps somehow and that I didn't go down a rabbit hole. :)
