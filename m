From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Mon, 07 Mar 2022 03:21:15 +0000
Message-ID: <160876.c1060150300@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1060150300
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poking around at `NIX_CFLAGS_COMPILE` shows interesting differences on x86_64 and aarch64, but I'm not sure if these differences are meaningful. What might be meaningful though is that `CoreFoundation.tbd` on aarch64 references libobjc but on x86_64 it doesn't (which might be why libobjc shows up on aarch64 and not on x86_64).
