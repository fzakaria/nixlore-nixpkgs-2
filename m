From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lirc: plugin ftdi is missing (pkg-config in depsBuildBuild)
Date: Thu, 10 Nov 2022 23:59:15 +0000
Message-ID: <200566.c1311056488@nixpkgs.nixlore.dev>
In-Reply-To: <200566@nixpkgs.nixlore.dev>
References: <200566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200566#issuecomment-1311056488
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg-config in both depsBuildBuild and nativeBuildInputs are not mutually exclusive

> The move does not raise an error with lirc version 0.10.2, which is currently available as PR #200558.

In this case pkg-config should probably only be in nativeBuildInputs as it sounds like needing it in depsBuildBuild was a bug (because libftdi1 is in buildInputs instead of nativeBuildInputs).
