From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 11 Apr 2023 20:21:05 +0000
Message-ID: <225513.c1504041457@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1504041457
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! This fixes SymPy, there is however another whole class that needs to be treated (and I think actually two cases therein) namely PythonCall packages (like PythonPlot) without any PyCall and with PyCall in the same depot.
In the second caseI use
```
    export JULIA_CONDAPKG_OFFLINE=yes
    export JULIA_CONDAPKG_BACKEND="System"
    export JULIA_CONDAPKG_EXE=${micromamba}/bin/micromamba
    export PYTHONHOME="${julia-python}" # necessary to find modules
    export JULIA_PYTHONCALL_EXE="@PyCall"
```
I think not all are strictly necessary, but the last one ist the most important one and should point to `python.interpreter` if there are no PyCall packages in the depot.
