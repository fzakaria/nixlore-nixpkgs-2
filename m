From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 11 Apr 2023 08:31:10 +0000
Message-ID: <225513.c1502907299@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1502907299
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍 Seems to work, with a non-critical error as it tries to access REPL history. This is x86_64-linux:

```
$ nix run --impure --expr 'with import (fetchTarball "https://github.com/codedownio/nixpkgs/archive/julia-modules.tar.gz") {}; juliaWithPackages ["Plots" "JSON3"]'
               _
   _       _ _(_)_     |  Documentation: https://docs.julialang.org
  (_)     | (_) (_)    |
   _ _   _| |_  __ _   |  Type "?" for help, "]?" for Pkg help.
  | | | | | | |/ _` |  |
  | | |_| | | | (_| |  |  Version 1.8.5 (2023-01-08)
 _/ |\__'_|_|_|\__'_|  |
|__/                   |

ERROR: SystemError: opening file "/nix/store/8nfb9v9xyay4419b22yb20mizpk4nja2-julia-depot/depot/logs/repl_history.jl": Read-only file system
Stacktrace:
  [1] systemerror(p::String, errno::Int32; extrainfo::Nothing)
    @ Base ./error.jl:176
# cut
[ Info: Disabling history file for this session
julia> using Plots

julia>
```
