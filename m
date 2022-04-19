From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Tue, 19 Apr 2022 08:38:12 +0000
Message-ID: <169201.c1102298755@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1102298755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `autoaudiosink` should be fixable with the following, I am just confused it does not complain to me. Or maybe the site only tries to play sound later in the flow.

```
env GST_PLUGIN_SYSTEM_PATH_1_0=$(nix-build -A gst_all_1.gstreamer.out)/lib/gstreamer-1.0:$(nix-build -A gst_all_1.gst-plugins-good)/lib/gstreamer-1.0
```

Though I still would not expect it to crash. Could you try enabling debug symbols:

```nix
environment.enableDebugInfo = true;
environment.systemPackages = with pkgs; [
  webkitgtk
  glib
  gtk3
];
```

and then running it with `G_DEBUG='fatal-warnings,fatal-criticals'` and get backtrace by entering `bt full` into `coredumpctl gdb` after it crashes?
