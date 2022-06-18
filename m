From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin cannot stream data since 22.05
Date: Sat, 18 Jun 2022 18:28:44 +0000
Message-ID: <178123.c1159533122@nixpkgs.nixlore.dev>
In-Reply-To: <178123@nixpkgs.nixlore.dev>
References: <178123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178123#issuecomment-1159533122
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think i've found the culprit. after upgrading jellyfin, the software continues using the `old` ffmpeg software ( linked to glibc2.33 ) and ignores the configuration done via the systemd service file.
This is due to the encodning configuration at `/var/lib/jellyfin/config/encoding.xml`.
It smells like an upstream-issue where the `--ffmpeg` flag does not re-configure the `encoding.xml` file.
