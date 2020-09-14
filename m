From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia says "ffmpeg: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory"
Date: Mon, 14 Sep 2020 10:31:52 +0000
Message-ID: <97890.c691967564@nixpkgs.nixlore.dev>
In-Reply-To: <97890@nixpkgs.nixlore.dev>
References: <97890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97890#issuecomment-691967564
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This sounds kind of like an error with the FFMPEG julia package and not with nixpkgs. I imagine there's no way for nixpkgs to know what shared libraries any potential julia package will depend on, so it's really up to julia packages themselves to handle that sort of thing.
> 
> One immediate workaround might be to run julia within a nix-shell that includes the necessary libraries.

Thank you ,I find out the issue: old version FFMPEG.jl doesnt take LD_LIBRARY_PATH of the system , so I change it from
const execenv = ("LD_LIBRARY_PATH" => string(libdir1, ":", libdir2, ":", libpath)) to
const execenv = ("LD_LIBRARY_PATH" => string(get(ENV, "LD_LIBRARY_PATH", ""),":",libdir1, ":", libdir2, ":", libpath))
