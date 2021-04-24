From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: add support for srt protocol
Date: Sat, 24 Apr 2021 20:56:53 +0000
Message-ID: <116173.c826152339@nixpkgs.nixlore.dev>
In-Reply-To: <116173@nixpkgs.nixlore.dev>
References: <116173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116173#issuecomment-826152339
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I was going to submit a patch that changes the build inputs of obs-studio from `ffmpeg` to `ffmpeg-full`. Would this be better? That works fine.

However, obs-studio isn't the only package effected by this. So is `mpv`, which also allows you to listen and call srt streams.

`mpv srt://0.0.0.0:9000?mode=listener`

You can then use obs-studio to stream to this by putting the following in as a stream url:

`srt://127.0.0.1:9000?mode=caller`.

Maybe we should just be compiling `srt` into `ffmpeg` by default? There are going to be applications that need this functionality going forward.
