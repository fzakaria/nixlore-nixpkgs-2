From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Sat, 04 Jun 2022 01:16:33 +0000
Message-ID: <175998.c1146487413@nixpkgs.nixlore.dev>
In-Reply-To: <175998@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#issuecomment-1146487413
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like cross-compilation and gobject introspection are mutually exclusive, until https://github.com/NixOS/nixpkgs/issues/72868 is fixed.

The pro case for the status quo of keeping introspection:
* keeps this package simple
* keeps this package aligned with upstream
* allows any clients that rely on introspection to keep working
* puts more emphasis on fixing the root cause: https://github.com/NixOS/nixpkgs/issues/72868

Cross-compilation is important to have, but is it worth losing the pros of keeping introspection?

FWIW, I think it's common for mobile NixOS users to compile natively (either on an existing aarch64 device, or via binfmt emulation).
