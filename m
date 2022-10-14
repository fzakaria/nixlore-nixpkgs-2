From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Fri, 14 Oct 2022 09:36:27 +0000
Message-ID: <154261.c1278749374@nixpkgs.nixlore.dev>
In-Reply-To: <154261@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#issuecomment-1278749374
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a weird issue with `click` not being propagated to `lingua` that I can't quite figure out, so I'm leaving this as a draft until someone does

logs:

```
Successfully built lingua
Finished creating a wheel...
Finished executing pipBuildPhase
installing
Executing pipInstallPhase
/build/lingua-4.15.0/dist /build/lingua-4.15.0
Installing collected packages: mautrix
Successfully installed mautrix-0.12.5
Processing ./lingua-4.15.0-py2.py3-none-any.whl
Requirement already satisfied: polib>=1.1.1 in /nix/store/l25r2vbndpcvkb85d0qpdk219lkzv6cz-python3.10-polib-1.1.1/lib/python3.10/site-packages (from lingua==4.15.0) (1.1.1)
ERROR: Could not find a version that satisfies the requirement click>=8.0.3 (from lingua) (from versions: none)
ERROR: No matching distribution found for click>=8.0.3
/build/mautrix-0.12.5
Finished executing pipInstallPhase
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3jaqslr2d19whzb1qdbh5wf63sih88jl-python3.10-mautrix-0.12.5

error: builder for '/nix/store/iqrv1qzwqxjpl4jq9906c9ri9l1w18sx-python3.10-lingua-4.15.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/lingua-4.15.0/dist /build/lingua-4.15.0
       > Processing ./lingua-4.15.0-py2.py3-none-any.whl
       > Requirement already satisfied: polib>=1.1.1 in /nix/store/l25r2vbndpcvkb85d0qpdk219lkzv6cz-python3.10-polib-1.1.1/lib/python3.10/site-packages (from lingua==4.15.0) (1.1.1)
       > ERROR: Could not find a version that satisfies the requirement click>=8.0.3 (from lingua) (from versions: none)
       > ERROR: No matching distribution found for click>=8.0.3
       > 
       For full logs, run 'nix log /nix/store/iqrv1qzwqxjpl4jq9906c9ri9l1w18sx-python3.10-lingua-4.15.0.drv'.
error: 1 dependencies of derivation '/nix/store/87cy46w8c959i8a6prsm1rg2sr3ydv6a-python3.10-Mako-1.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p5q4yzbfwwlnng1zw1iy0162h8p1qlfl-python3.10-alembic-1.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qp5hvfl2h8hwa6zyi9j0px20isxr9h6z-python3.10-maubot-0.2.0.drv' failed to build
```
