From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sun, 26 Mar 2023 13:43:16 +0000
Message-ID: <221229.c1484101138@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1484101138
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have been able to reproduce the issue you two are seeing, @sbruder and @nessdoor 

I'm specifically testing it using this flake.nix: https://github.com/euank/kitchen-sink/blob/dc9063b895a4dff305e898d27420f408d587c7b3/nix/anki-repro/flake.nix

With that flake.nix, I can run the following to reproduce, and then fix, a failure to launch under wayland with sway:

```
$ nixos-rebuild build-vm --flake '.#test'
$ ./result/bin/run-nixos-vm

# at the prompt
Username: test
Password: password

tty $ sway

vm $ QT_QPA_PLATFORM=wayland anki
# fails

vm $ QT_PLUGIN_PATH=/run/current-system/sw/lib/qt-6/plugins QT_QPA_PLATFORM=wayland anki
# works
```

The two things I had to do to go from broken to working in my repro above were:

1. Add [qt6.qtwayland](https://github.com/euank/kitchen-sink/blob/dc9063b895a4dff305e898d27420f408d587c7b3/nix/anki-repro/flake.nix#L34) to my packages so that `/run/current-system/sw/lib/qt-6/plugins/platforms/libqwayland-generic.so` existed
2. Update `QT_PLUGIN_PATH` to include `/run/current-system/sw/lib/qt-6/plugins`

My suspicion is that qt5 applications work for you because QT_PLUGIN_PATH has qt5.qtwayland in it, but you don't have qt6.qtwayland setup in the same way. I think qt5 and qt6 apps both read the same QT_PLUGIN_PATH and QT_QPA_PLATFORM, so since somewhere you've got QT_QPA_PLATFORM=wayland set, you're promising anki that the qt6 wayland plugin exists.

That's just my guess though. Want to check what you've got in `QT_PLUGIN_PATH` and `QT_QPA_PLATFORM` on your machines, and whether adding `qt6.qtwayland` into your plugin path fixes it?
