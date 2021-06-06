From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nyxt: fix on darwin
Date: Sun, 06 Jun 2021 09:56:14 +0000
Message-ID: <125113.c855371739@nixpkgs.nixlore.dev>
In-Reply-To: <125113@nixpkgs.nixlore.dev>
References: <125113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125113#issuecomment-855371739
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmercouris Thanks for looking into this. I've enabled the GI-GTK renderer [in my branch](https://github.com/midchildan/nixpkgs/commit/3e9cc787d07ee91fe39f1d91f909f8bc8b89dac1), but the problem still remains. Judging from the debug logs, the key inputs seem to be forwarded to webkit-gtk, so I'm now attempting to get debug logs out of WebKit.
```
WARNING:
   Type initializer for class 'GdkX11DeviceXI2' (GType 'GDK-X11-DEVICE-XI2') is invalid: foreign symbol 'gdk_x11_device_xi2_get_type'
WARNING:
   Type initializer for class 'GdkX11DeviceManagerCore' (GType 'GDK-X11-DEVICE-MANAGER-CORE') is invalid: foreign symbol 'gdk_x11_device_manager_core_get_type'
WARNING:
   Type initializer for class 'GdkX11DeviceManagerXI2' (GType 'GDK-X11-DEVICE-MANAGER-XI2') is invalid: foreign symbol 'gdk_x11_device_manager_xi2_get_type'
WARNING:
   Type initializer for class 'GtkPlug' (GType 'GTK-PLUG') is invalid: foreign symbol 'gtk_plug_get_type'
WARNING:
   Type initializer for class 'GtkSocket' (GType 'GTK-SOCKET') is invalid: foreign symbol 'gtk_socket_get_type'
<INFO> [18:42:57] Listening to socket "nyxt/nyxt.socket".
Nyxt version 2.0.0
<INFO> [18:42:57] Loading Lisp file "/Users/midchildan/.config/nyxt/auto-config.lisp".
<DEBUG> [18:42:57] Lisp file "/Users/midchildan/.config/nyxt/init.lisp" does not exist.
<DEBUG> [18:42:57] Initializing GI-GTK Interface
<DEBUG> [18:43:18] BASE-MODE enabled.
<DEBUG> [18:43:18] WEB-MODE enabled.
<DEBUG> [18:43:18] VI-NORMAL-MODE enabled.
<DEBUG> [18:43:18] HELP-MODE enabled.
<DEBUG> [18:43:18] VI-NORMAL-MODE enabled.
<DEBUG> [18:43:18] PROMPT-BUFFER-MODE enabled.
Fontconfig error: Fontconfig error: Cannot load default config fileCannot load default config file

Fontconfig error: Cannot load default config file
Fontconfig error: Cannot load default config file
<DEBUG> [18:43:24] Found key binding "button1" to VI-BUTTON1
<WARN> [18:43:24] Warning: Error on GTK thead: NIL fell through ETYPECASE expression.
                    Wanted one of (GDK:GDK-EVENT-BUTTON GDK:GDK-EVENT-KEY
                                   GDK:GDK-EVENT-SCROLL).
<DEBUG> [18:43:25] NYXT::KEY-STRING: "a" NYXT::KEYCODE: 0 CHARACTER: #\a NYXT::KEYVAL-NAME: "a"
<DEBUG> [18:43:25] Fallback forward key "\"a\""
<INFO> [18:43:26] Deleting socket "nyxt/nyxt.socket".
```
I've also created a fix for the GI-GTK renderer in https://github.com/atlas-engineer/nyxt/pull/1476 to fix a Darwin crash.
