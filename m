From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengothic: 1.0.3756 -> 1.0.4259
Date: Sun, 13 Dec 2026 14:02:06 +0000
Message-ID: <601833.c7673674368@nixpkgs.nixlore.dev>
In-Reply-To: <601833@nixpkgs.nixlore.dev>
References: <601833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601833#issuecomment-7673674368
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our package does not ship the new binary yet, and it is probably for the best: the file picker is only available on windows and darwin. Linux have this warning on the logs:

> 2026-12-13T12:54:20.1007764Z opengothic> /build/source/spacer/ui/dialogs/openfiledialog.cpp:134:3: warning: #warning "file dialog not implemented on this OS" [-Wcpp]
> 2026-12-13T12:54:20.1011491Z opengothic>   134 | # warning "file dialog not implemented on this OS"
> 2026-12-13T12:54:20.1014818Z opengothic>       |   ^~~~~~~

It's a preview, and its import dialog doesn't work on Linux. We could have it available right now on darwin if you prefer, but I would just skip it for now and ship it when it is available on all platforms.
