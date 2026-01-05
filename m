From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-themes-extra: Make gtk2 dependency optional
Date: Mon, 05 Jan 2026 21:33:20 +0000
Message-ID: <151290.c3712161536@nixpkgs.nixlore.dev>
In-Reply-To: <151290@nixpkgs.nixlore.dev>
References: <151290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151290#issuecomment-3712161536
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact all I need to make those programs work is this

```nix
    (pkgs.writeTextFile {
      name = "adwaita-dark";
      destination = "/share/themes/Adwaita-dark/gtk-3.0/gtk.css";
      text = ''@import url("resource:///org/gtk/libgtk/theme/Adwaita/gtk-contained-dark.css");'';
    })
```

Maybe this should be added to somewhere by default?
