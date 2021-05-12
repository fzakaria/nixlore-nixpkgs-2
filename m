From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Wed, 12 May 2021 19:48:22 +0000
Message-ID: <119433.c840052001@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-840052001
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My poor, temporary solution was to copy `NotoSansCJK.ttc` (a 118 MiB file...) to `~/.local/share/fonts`, which flatpak apps get automatic access to. Using a symlink doesn't work, since it links outside of what flatpak is allowed access to.

A proper solution might involve collecting a list of all the store paths for system fonts, and building a big list of bubblewrap `--ro-bind`s that gets passed to flatpak, which could be done in the flatpak NixOS module. For example:

```
--ro-bind /nix/store/lz4p3vhvxzjwycbdaj9xfav41h4c1j7v-noto-fonts-cjk-2.001/share/fonts/opentype/noto-cjk/NotoSansCJK.ttc /run/host/fonts/NotoSansCJK.ttc
```
