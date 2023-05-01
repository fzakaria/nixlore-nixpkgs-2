From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.19.0 -> 1.20.0
Date: Mon, 01 May 2023 14:57:32 +0000
Message-ID: <229282.c1529799246@nixpkgs.nixlore.dev>
In-Reply-To: <229282@nixpkgs.nixlore.dev>
References: <229282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229282#issuecomment-1529799246
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got another AttributeError, but I thought it was because I am not using GNOME.
In fact, the current 1.19.0 has the same error.
```
(komikku:2633255): dconf-WARNING **: 23:52:56.256: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
Traceback (most recent call last):
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/application.py", line 124, in do_command_line
    self.do_activate()
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/application.py", line 119, in do_activate
    self.window = ApplicationWindow(application=self, title='Komikku', icon_name=self.application_id)
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/application.py", line 274, in __init__
    self.assemble_window()
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/application.py", line 387, in assemble_window
    self.webview = Webview(self)
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/webview.py", line 55, in __init__
    session_type = GLib.getenv('XDG_SESSION_TYPE').capitalize()
AttributeError: 'NoneType' object has no attribute 'capitalize'
```
