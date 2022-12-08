From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Thu, 08 Dec 2022 03:26:19 +0000
Message-ID: <171202.c1341936911@nixpkgs.nixlore.dev>
In-Reply-To: <171202@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#issuecomment-1341936911
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems like `coqPackages` are meant to be installed alongside `coq` in the same environment. For example, if I build `coqPackages.ceres`, it produces a lib path `result/lib/coq/8.16/user-contrib/Ceres`. Presumably `coq` will search these kinds of paths when you do an `Import`.

However, it's not working too well for me. I tried installing `coq` alongside `coqPackages.ceres`, and the import still failed. I notice `coq` alone produces `lib/coq/user-contrib` so perhaps there's a slight mismatch here.

EDIT: it does work in `coqide` though. That must be setting up search paths differently.
