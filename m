From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Thu, 08 Oct 2020 03:13:17 +0000
Message-ID: <93457.c705303891@nixpkgs.nixlore.dev>
In-Reply-To: <93457@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-705303891
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm not sure where the follow-up to this issue should be, in this merged PR or in #99236?)

* * *

The issue has been tracked down a bit more. First of all, any time you get the following error on Hydra, assume that it is masking another problem.
```
error: unexpected EOF reading a line
```
The [hydra bug](https://github.com/NixOS/hydra/issues/822) to fix it in there at some point.

* * *

This interpretation is likely wrong, but maybe relevant, I have to re-run the eval since the rootfs was filled.
I'm not sure what this all means though:
```
31427 read(10, "lyst-Runtime-5.90126.tar.gz\\\";\\n      sha256 = \\\"66f08334bf8b70049e77c0dcafd741c568e6f1341b2ffbb531a93833638d3986\\\";\\n    };\\n    buildInputs = [ TestFatal Typ\"..., 65536) = 65536\n31427 write(9, \"MooseXTypesLoadableClass TieIxHash ];\\n    meta = {\\n      description = \\\"DBIx::Class::Schema Model Class\\\";\\n      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];\\n    };\\n  };\\n\\n  CatalystRuntime = buildPerlPackage {\\n    pname = \\\"Catalyst-Runtime\\\";\\n    version = \\\"5.90126\\\";\\n    src = fetchurl "..., 38273) = 38273
31427 write(9, "lyst-Runtime-5.90126.tar.gz\\\";\\n      sha256 = \\\"66f08334bf8b70049e77c0dcafd741c568e6f1341b2ffbb531a93833638d3986\\\";\\n    };\\n    buildInputs = [ TestFatal Typ\"..., 65536) = 65536\n31427 write(9, \"MooseXTypesLoadableClass TieIxHash ];\\n    meta = {\\n      description = \\\"DBIx::Class::Schema Model Class\\\";\\n      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];\\n    };\\n  };\\n\\n  CatalystRuntime = buildPerlPackage {\\n    pname = \\\"Catalyst-Runtime\\\";\\n    version = \\\"5.90126\\\";\\n    src = fetchurl "..., 38273) = 38273
31427 close(10)                         = 0
31427 write(9, "\0\0\0\0\0\0\0\1\0\0\0\0\0\0\0)\0\0\0\0\0\0\0\1\0\0\0\0\0\0\0)\0\0\0\0\0\0\0\1\0\0\0\0\0\0\0)\0\0\0\0\0\0\0", 55) = 55
31427 read(9, "ptxc\0\0\0\0@\0\0\0\0\0\0\0preallocating file of 20528731521 bytes: No space left on device\1\0\0\0\0\0\0\0", 32768) = 88
31427 close(9)                          = 0
31427 write(8, "{\"error\":\"preallocating file of 20528731521 bytes: No space left on device\"}\n", 77) = 77
```
Though it looks like it's trying to make a huge archive? Maybe?

I assume so because it's failing [archive.cc@`preallocateContents`](https://github.com/NixOS/nix/blob/f66bbd8c7bb1472facf8917e58e3cd4f6ddfa1b5/src/libutil/archive.cc#L326-L354).

I have [way more logging](https://gist.github.com/b896865cd8da9f6185c62f9f6bc37443) in this 6.7MiB gist. Totally unfiltered. In case it helps.

Anyway, that's one more step forward resolving the problem.
