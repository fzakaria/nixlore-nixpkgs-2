From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Not_access_local_directory_(such_as_'/home/user/...')_in_th?= =?utf-8?q?e_runHook_such_as_=E2=80=9CpatchPhase=E2=80=9D=EF=BC=8C?= =?utf-8?q?=E2=80=9CinstallPhase=E2=80=9D_..._=3F?=
Date: Tue, 25 Aug 2020 17:41:21 +0000
Message-ID: <95656.c680172647@nixpkgs.nixlore.dev>
In-Reply-To: <95656@nixpkgs.nixlore.dev>
References: <95656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95656#issuecomment-680172647
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know anythings about the nix.sandboxPaths from "https://nixos.org/nixos/manual/options.html#opt-nix.sandboxPaths" as well as nix.sandboxPaths ?

That might work, but it could hinder reproducibility. I think you should be asking, "why do i need a home directory when building this package".

Generally we just do something like `HOME=$TMPDIR` if it's just for temp files. If it's trying to install files in HOME, then that's a different issue.
