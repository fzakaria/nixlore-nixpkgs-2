From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-emoji: 3.1.0 -> 3.2.0
Date: Tue, 18 Apr 2023 01:55:45 +0000
Message-ID: <226715.r1389156415@nixpkgs.nixlore.dev>
In-Reply-To: <226715@nixpkgs.nixlore.dev>
References: <226715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226715#pullrequestreview-1389156415
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and seems to work for me.

I made the following snippet to test with:

```bash
nix_() { nix --experimental-features 'nix-command flakes' "$@" }

rofiEmojiOut=$(nix_ build .#rofi-emoji --print-out-paths)
XDG_DATA_DIRS="$rofiEmojiOut/share" nix_ run .#rofi -- \
    -plugin-path $rofiEmojiOut/lib/rofi \
    -modi emoji \
    -show emoji
```

I can confirm that Emoji 15.0 emoji now show up: when using `nixpkgs#rofi-emoji`, "shaking face" can't be found. When using `.#rofi-emoji` on this branch, "shaking face" is found.

Nix changes look trivially correct. LGTM.

Reviewed-by: jchv <jchv@users.noreply.github.com>
