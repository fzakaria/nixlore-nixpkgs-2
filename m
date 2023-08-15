From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noson: fix pulse audio streaming support
Date: Tue, 15 Aug 2023 11:40:20 +0000
Message-ID: <246851.c1678793112@nixpkgs.nixlore.dev>
In-Reply-To: <246851@nixpkgs.nixlore.dev>
References: <246851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246851#issuecomment-1678793112
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it'd be cleaner to keep things as they are, but add another preFixup step:

    wrapProgram "$out/bin/noson-app" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio ]}

Launching noson-gui or noson-cli directly wouldn't find libpulse, but the normal entrypoint (`noson-app` or `noson-app --cli`) would.

@anund: Thoughts? Genuinely conflicted on this one.
