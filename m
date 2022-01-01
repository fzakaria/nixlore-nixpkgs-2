From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.writePython2: remove / writers.writePyPy{2,3}: init
Date: Sat, 01 Jan 2022 19:52:26 +0000
Message-ID: <150132.c1003608446@nixpkgs.nixlore.dev>
In-Reply-To: <150132@nixpkgs.nixlore.dev>
References: <150132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150132#issuecomment-1003608446
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch This is just a helper to write a python script from a nix expression and have a given interpreter (Python2) set. To my knowledge this helper was not used in nixpkgs and most likely unused outside nixpkgs.
We want to retire Python2 from nixpkgs, because it is EOL and will not get any security fixes. 
If you still need to write scripts with Python2 syntax from a nix expression, you can simply switch to writePyPy2, which will set PyPy as interpreter in the scripts shebang line. All other are urged to convert their scripts to Python3.
Further, we did not "break" the API, we rather deprecated it. You can always revive the python2-writer with an overlay without side-effects on the other script-writing helpers, if you have the need to keep it.
