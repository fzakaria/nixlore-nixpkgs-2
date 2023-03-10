From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 10 Mar 2023 02:21:47 +0000
Message-ID: <167863.c1463124661@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#issuecomment-1463124661
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need `catfile`? This is NixOS only anyway, right? So the slashes should be fine in my opinion. Is there a good reason for using `catfile` here?

As I understand it all string interpolations used in this script can have a path, not just a filename/dirname as the value of their variables (e.g. `/etc/$fn`). The docs on `File::Spec::catfile` don't seem to mention how/if this is dealt with. Taking a peek at the current [`File/Spec/Unix.pm`](https://metacpan.org/release/XSAWYERX/PathTools-3.75/source/lib/File/Spec/Unix.pm), it seems to deal with this as expected though.

What we would gain from using `catfile` is a canonicalization of the paths we use. Other than that, given that this code only runs on unix systems, behavior seems identical to naive string interpolation. While canonicalization results in cleaner final paths, non-canonicalized paths might give more insight as part of a warning string into how an invalid path might have been generated, when an issue occurs. Most paths should also be clean to begin with unless a NixOS module or the user config sets an already non-canonical filename in `environment.etc`. I'd argue that due to this we should probably not canonicalize paths, and hence not use `File::Spec::catfile`.
