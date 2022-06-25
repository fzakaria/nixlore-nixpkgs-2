From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] coreutils: 9.0 -> 9.1
Date: Sat, 25 Jun 2022 12:46:18 +0000
Message-ID: <169046.c1166276717@nixpkgs.nixlore.dev>
In-Reply-To: <169046@nixpkgs.nixlore.dev>
References: <169046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169046#issuecomment-1166276717
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this of causing my macos 10.15 systems to produce garbage binaries in some circumstances. Reproducible case `${ffmpeg}/lib/libavcodec.dylib`. It's definitely corrupted by something *late* in ffmpeg's build, after `checkPhase` but before `fixupPhase`. Might be a matter of figuring out exactly what the `installPhase` is doing.
