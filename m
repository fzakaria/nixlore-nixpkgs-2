From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks: patch out hardcoded path
Date: Wed, 20 Jan 2021 14:07:17 +0000
Message-ID: <109608.c763628354@nixpkgs.nixlore.dev>
In-Reply-To: <109608@nixpkgs.nixlore.dev>
References: <109608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109608#issuecomment-763628354
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed it so the binaries are injected with `wrapProgram` (but only when stdenv is Linux) and the hardcoded path is fixed with the patch. Since the darwin breakage was due to the pulseaudio injection this should work on all platforms. I wasn't able to test the Darwin build, since I don't have a Darwin machine.
