From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin fails to transcode due to dependency error in libpng16
Date: Thu, 29 Apr 2021 22:32:38 +0000
Message-ID: <96321.c829638203@nixpkgs.nixlore.dev>
In-Reply-To: <96321@nixpkgs.nixlore.dev>
References: <96321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96321#issuecomment-829638203
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @minijackson I'm using Jellyfin version 10.7.1 and there is no FFmpeg path in the web interface however, I did found a way to fix it, I followed instruction given in issue #103218 and I found out that the hash path used by jellyfin was different from the path set inside `/var/lib/jellyfin/config/encoding.xml` in the tag `<EncoderAppPath>/nix/store/path-to-old-derivation-of-ffmpeg/ffmpeg<EncoderAppPath>` And also `<EncoderAppPathDisplay>/nix/store/path-to-old-derivation-of-ffmpeg/ffmpeg<EncoderAppPathDisplay>`, after changing these values I did a `systemctl restart jellyfin` and that fixed the problem.
