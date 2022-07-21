From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add platforms
Date: Thu, 21 Jul 2022 02:42:54 +0000
Message-ID: <182294.c1190974359@nixpkgs.nixlore.dev>
In-Reply-To: <182294@nixpkgs.nixlore.dev>
References: <182294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182294#issuecomment-1190974359
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the target platform isn't in `platforms`, it still gets built if it's a dependency? 

Yes.  `ffmpeg` / `ffmpeg_4` is already cached but `ffmpeg_5` isn't as it isn't used by any other derivations.

> Could've sworn the platforms list was taken into account in that case, and would require allowing the building of unsupported packages.

That may be how it is supposed to work but not how it actually works ... would need to set `badPlatforms`, `hydraPlatforms` or `broken` to stop `ffmpeg` / `ffmpeg_4` from being built/used in other derivations.
