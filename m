From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME gtd app
Date: Tue, 04 Aug 2020 19:50:21 +0000
Message-ID: <93370.c668792202@nixpkgs.nixlore.dev>
In-Reply-To: <93370@nixpkgs.nixlore.dev>
References: <93370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93370#issuecomment-668792202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pep8 failure happens because `check` is default target in the `Makefile`:

https://github.com/getting-things-gnome/gtg/blob/b381aa0378a5bfe206dec8d70757e387cdc9c5f6/Makefile#L23

so our default `buildPhase` runs it.

Switching to `meson` build system will avoid using the `Makefile`.
