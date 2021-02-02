From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Tue, 02 Feb 2021 08:31:15 +0000
Message-ID: <103049.c771462429@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-771462429
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we will lose some Google account related stuff in chromium quite soon[1], I am looking into using Chrome for some stuff. At the moment I am using Chromium via `chromium -enable-features=UseOzonePlatform -ozone-platform=wayland --disable-gpu-memory-buffer-video-frames` and it is wonderfully fast and smooth (sway, nixos-unstable, intel-gpu), even though I have to disable something about video acceleration[2].
None of the three Chrome builds start with `-enable-features=UseOzonePlatform -ozone-platform=wayland` as reported in this Github issue. When _also_ adding `-disable-gpu` it runs (as a Wayland window), but the performance is bad.

[1] https://www.omgubuntu.co.uk/2021/01/chromium-sync-google-api-removed#:~:text=Sync%20Features%20Will%20Stop%20Working%20on%20March%2015,-By%20Joey%20Sneddon&text=Users%20of%20the%20Chromium%20web,builds%20from%20March%2015%2C%202021.
[2] https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-770546801
