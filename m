From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "NixOS Manual" icon is distorted on GNOME
Date: Tue, 20 Dec 2022 16:31:21 +0000
Message-ID: <190867.c1359685421@nixpkgs.nixlore.dev>
In-Reply-To: <190867@nixpkgs.nixlore.dev>
References: <190867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190867#issuecomment-1359685421
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the icon is not a square:

```ShellSession
$ file /nix/store/f3jfvl215b5szs0408vxnqmhfyvb6a2j-nixos-icons-2021-02-24/share/icons/hicolor/512x512/apps/nix-snowflake.png
/nix/store/f3jfvl215b5szs0408vxnqmhfyvb6a2j-nixos-icons-2021-02-24/share/icons/hicolor/512x512/apps/nix-snowflake.png: PNG image data, 512 x 444, 16-bit/color RGBA, non-interlaced
```

And GNOME Shell [assumes icons are square](https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/3652).

[Icon theming spec](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html) does not really say that icons must be square but there is only a single size parameter so I would not be surprised if more apps make this assumption.
