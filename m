From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Sun, 08 Nov 2020 22:50:23 +0000
Message-ID: <101933.c723677651@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-723677651
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `addOpenGLRunpath` could help? Example usage:

https://github.com/NixOS/nixpkgs/blob/126e5c1bd15a26688b387da1a33b8b20e058b15d/pkgs/applications/video/mpv/default.nix#L152-L154

https://github.com/NixOS/nixpkgs/blob/126e5c1bd15a26688b387da1a33b8b20e058b15d/pkgs/applications/video/mpv/default.nix#L219-L223

According to this:

https://github.com/NixOS/nixpkgs/blob/126e5c1bd15a26688b387da1a33b8b20e058b15d/pkgs/build-support/add-opengl-runpath/setup-hook.sh#L1-L7

It should be possible to test with an existing Julia build if it helps using `LD_LIBRARY_PATH` with `/run/opengl-driver/lib`.
