From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia says "ffmpeg: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory"
Date: Sun, 13 Sep 2020 21:45:36 +0000
Message-ID: <97890.c691730004@nixpkgs.nixlore.dev>
In-Reply-To: <97890@nixpkgs.nixlore.dev>
References: <97890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97890#issuecomment-691730004
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds kind of like an error with the FFMPEG julia package and not with nixpkgs. I imagine there's no way for nixpkgs to know what shared libraries any potential julia package will depend on, so it's really up to julia packages themselves to handle that sort of thing.

One immediate workaround might be to run julia within a nix-shell that includes the necessary libraries.
