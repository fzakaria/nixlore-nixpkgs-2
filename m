From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Mon, 21 Dec 2020 14:37:32 +0000
Message-ID: <104160.c749005632@nixpkgs.nixlore.dev>
In-Reply-To: <104160@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#issuecomment-749005632
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it and everything works except for the button "floating window exceptions" and "Active Hint Color". This is the error message:
```
JS ERROR: GLib.SpawnError: Failed to execute child process “gjs” (No such file or directory)
                                                  color_selector/<@/run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/panel_settings.js:236:25
```
and
```
JS ERROR: GLib.SpawnError: Failed to execute child process “gjs” (No such file or directory)
                                                  async_process@/run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/utils.js:76:10
                                                  exception_dialog@/run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/extension.js:313:15
                                                  floating_window_exceptions/<@/run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/panel_settings.js:80:13
                                                  activate@resource:///org/gnome/shell/ui/popupMenu.js:191:14
                                                  vfunc_button_release_event@resource:///org/gnome/shell/ui/popupMenu.js:138:14
```
A fix **might** be to create a wrapper or set `propagatedBuildInputs = [ pkgs.gjs ]`
