From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.47.5 -> 0.48.0
Date: Sat, 22 Oct 2022 06:57:28 +0000
Message-ID: <196304.c1287653636@nixpkgs.nixlore.dev>
In-Reply-To: <196304@nixpkgs.nixlore.dev>
References: <196304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196304#issuecomment-1287653636
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this out locally and things worked in general, but I had some really strange opus transcode regressions:  on multiple clients (both the builtin web UI and play:sub on iOS) transcodes from flac -> opus would hang forever, but only for certain files.  flac -> mp3 (or flac without transcoding) on the same files was fine.  Turned up logging to the highest level and got nothing interesting, navidrome was indicating that it was transcoding/streaming the files as normal.

I'd guess this has to be an ffmpeg problem?  Not sure what to think.
