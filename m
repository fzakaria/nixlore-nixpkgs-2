From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.opencv4 missing the UMat type
Date: Fri, 13 Nov 2020 22:32:22 +0000
Message-ID: <91791.c727068014@nixpkgs.nixlore.dev>
In-Reply-To: <91791@nixpkgs.nixlore.dev>
References: <91791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91791#issuecomment-727068014
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem at this line:

https://github.com/NixOS/nixpkgs/blob/13a3e5023192b62d6c5662c37549d8bb9e5e6a28/pkgs/development/libraries/opencv/4.x.nix#L175 

The patch causes `modules/python/src2/gen2.py` to skip over `modules/core/misc/python/shadow_umat.hpp` which contains the actual definition of UMat used by the Python bindings. I commented out that line and everything works now. It appears the original issue #26304 mentioned in the comments was fixed another way in the meantime as `enableContrib = true` builds and works too.

I'm not sure of the overall implications of just removing this line. Maybe an exception for that specific file should be added instead? By the way, the 3.x version has the same problem and solution.

Maintainers, do you have any input? I can submit a PR to just cut out that line. @mdaiter @basvandijk
