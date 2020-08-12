From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] systemd: 245.6 -> 246
Date: Wed, 12 Aug 2020 10:09:48 +0000
Message-ID: <94354.c672782305@nixpkgs.nixlore.dev>
In-Reply-To: <94354@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354#issuecomment-672782305
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently these paths are in the library are [now also exposed](https://github.com/systemd/systemd/commit/9c5bb2033db0c0927593b929ff760b69295a9f70) by [`sd_path_lookup*`](https://www.freedesktop.org/software/systemd/man/sd_path_lookup.html), which seems public libsystemd API :-/ (thanks @jtojnar)

I'm not really if it's wise to put all this logic into a generic library other applications link against, if it still contains hardcoded paths - IMHO, these applications should either ask the systemd `.pc` files during build-time, or if this can change at runtime, the libsystemd API should ask the running systemd for the paths currently active on the system, by asking pid 1 via IPC.

I'll take a look where this method is used inside of systemd itself, and whether we can/want to point these paths to something else (either by changing meson flags, or by patching the code). It seems some of the code added in above commit doesn't properly honor the path structure anyways, but uses some hardcoded strings in first place - maybe we should have a discussion with upstream about how to structure these paths.

If this all doesn't work out, we might have to give up the multi-output nature of systemd (and ship everything in a bigger single output).
