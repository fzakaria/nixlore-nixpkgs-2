From: "Diamondy4" <Diamondy4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svp: init at 4.5.210-2
Date: Wed, 15 Nov 2023 01:07:14 +0000
Message-ID: <254332.c1811638868@nixpkgs.nixlore.dev>
In-Reply-To: <254332@nixpkgs.nixlore.dev>
References: <254332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254332#issuecomment-1811638868
X-GitHub-Login: Diamondy4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @xddxdd,

I'm encountering an issue when trying to connect independently opened MPV to SVP. When I launch MPV with `--input-ipc-server=/tmp/mpvsocket` (or same global conf), SVP fails to connect with error message `VideoPlayer: unable to find mpv's PID`.

It seems that the buildFHSEnv (bubblewrap) is creating an environment where lsof can't detect process IDs outside of it, even with false unsharePid/unshareIpc.

This issue particularly affects scenarios where applications launch MPV with some opaque args, yt-dlp like. Since SVP’s MPV integration is primarily GUI-based, these instances fail to connect to SVP.

Could you provide any guidance for enabling SVP to connect with MPV instances opened this way?
