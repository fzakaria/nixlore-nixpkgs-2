From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Tue, 06 Dec 2022 17:22:10 +0000
Message-ID: <204198.c1339718106@nixpkgs.nixlore.dev>
In-Reply-To: <204198@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#issuecomment-1339718106
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you normalise order, `buildInputs` and `configureFlags` closures are now identical for ffmpeg and ffmpeg-full on { x86_64, aarch64 } x { linux, darwin } except for `configureFlags` that:

* now explicitly disable `ffmpeg-full` features in regular `ffmpeg`
* are obviated (i.e. pkg-config discovery)
* explicitly enable features that were implicitly enabled before (i.e. manpages)
* were empty strings

and `null` `buildInputs`.
