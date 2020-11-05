From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 05 Nov 2020 17:31:15 +0000
Message-ID: <102613.c722524989@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-722524989
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something like this in mk-python-derivation.nix:

```
let
  pythonBuild = mkDerivation rec {
     ...
  }
in if lib.hasAttr "propagatedBuildInputs" attrs
  then
    lib.warn "Using propagatedBuildInputs to pass python packages has been deprecated in nixpkgs, please use requiredPythonModules instead. See https://github.com/NixOS/nixpkgs/pull/102613 for justification" pythonBuild
  else
    pythonBuild
```

if we really wanted to, we could check if any of the propagatedBuildInputs are pythonModules, and only emit the warning then; which would be much better of a user experience.
