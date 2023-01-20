From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: patch bash completion file to access python3 (resumed)
Date: Fri, 20 Jan 2023 07:09:25 +0000
Message-ID: <211730.c1397998540@nixpkgs.nixlore.dev>
In-Reply-To: <211730@nixpkgs.nixlore.dev>
References: <211730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211730#issuecomment-1397998540
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An off-topic question about this package: Is there any reason to undo the wrapProgram wrapping? IIUC, it is part of the default behavior of `buildPythonApplication`.

The behavior is implemented in `wrapPythonProgramsIn` bash function, which patches the `#!/usr/bin/env python3` shebang and call `wrapProgram` for each python script found in the directory. `wrapPythonPrograms` calls `wrapPythonProgramsIn` to patch all the python scripts inside `$out/bin`, and `mk-python-derivation.nix` calls wrapPythonPrograms in postFixup when `!dontWrapPythonPrograms`.

Should there be such a need, maybe the Python package toolchain could provide an option to disable the wrapping.
