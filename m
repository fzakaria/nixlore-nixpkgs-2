From: "valconius" <valconius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sponsorblock.nix in mpvScripts has a typo
Date: Sat, 22 Aug 2020 23:16:44 +0000
Message-ID: <96041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96041
X-GitHub-Login: valconius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One would normally write, within their configuration.nix,
`(mpv-with-scripts.override {
      scripts = [
        mpvScripts.mpris
        mpvScripts.sponsorblock
        mpvScripts.simple-mpv-webui
        mpvScripts.convert
      ];
    })`

This fails unless the "mpvScripts.sponsorblock" is removed.

In the sponsorblock.nix page, things like pname use an underscore...
`pname = "mpv_sponsorblock";`
... but every other mpvScripts nix file uses a dash, such as...
`pname = "mpv-mpris";`.

I am rather new to Nix, so I don't know how to correct this myself on my local machine to check if just replacing the underscore with the dash would fix everything, but that seems to be the only difference between the failure and the success.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96041
