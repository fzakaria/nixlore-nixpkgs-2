From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Tue, 31 Jan 2023 19:02:31 +0000
Message-ID: <210256.c1410912799@nixpkgs.nixlore.dev>
In-Reply-To: <210256@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#issuecomment-1410912799
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Coming from a curiosity standpoint, I'm confused about the differences between having getopt explicitly as a dependency in the derivation vs using resholve.mkDerivation. I noticed on your diff that I still need to list getopt in the solutions section of the derivation, so why not just include the getopt package?

Not certain exactly how to interpret "having" and "include" here, but maybe I can cover it with a general answer. 

The resholve builder (currently, at least) first runs a normal build with `stdenv.mkDerivation`. Then it runs an outer build using the first as its source, and the `solutions` attr to specify one or more groups of scripts to resolve and how (including what packages to resolve executables from). 

I separate it like this because some packages will have their own build process rather than just being a ready-to-use script; it's easier to let them build normally than try to find the right place to inject resholve in their process without breaking any of their build/check/install/installcheck assumptions. 

resholve could indeed schlorp up whatever is on PATH (including buildInputs), but I elected to make it very explicit to avoid automatically picking up anything unexpected and undocumented. This is a little extra work, but also a little less confusing if, say, someone needs to use resholve on scripts that expect to run variants of common utilities like those in busybox/toybox.

I left getopt in `buildInputs` because the tests failed without it. But now that you've asked the question, I realize I probably should've moved it to checkInputs.
