From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 94.0.4606.50 -> 97.0.4692.56
Date: Tue, 04 Jan 2022 10:21:58 +0000
Message-ID: <153247.c1004686916@nixpkgs.nixlore.dev>
In-Reply-To: <153247@nixpkgs.nixlore.dev>
References: <153247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153247#issuecomment-1004686916
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anyone can point me to another source I'm more than happy to amend the PR.

You might want to download https://downloads.vivaldi.com/stable/vivaldi-stable_5.0.2497.32-1_amd64.deb and unpack the `data.tar.xz` within. `opt/vivaldi/update-ffmpeg` seems to contain the relevant versions and links.

> All I know is Vivaldi was crashing constantly on any site with media present without this change.

From my own experience running the browser, it is unable to play media on the first run after install/update, and it seems to run the above mentioned script to fetch an updated copy of ffmpeg into the user's home directory under `$HOME/.local/lib/vivaldi`, it is not known what the copy under `opt/vivaldi/lib` is used for.

IMO it might be better to stop making ffmpeg-codec optional part of vivaldi and pull in the given version in the script directly within the build to make the build more reproducible.
