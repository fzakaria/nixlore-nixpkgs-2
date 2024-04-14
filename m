From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabby
Date: Sun, 14 Apr 2024 05:35:52 +0000
Message-ID: <233509.c2053916050@nixpkgs.nixlore.dev>
In-Reply-To: <233509@nixpkgs.nixlore.dev>
References: <233509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-2053916050
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Except when running `tabby` I get this error: `Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory`

Hmm.... try running `ldd` on the tabby executable. It would show every dynamically linked library it's expecting, and libGL should turn out blank. I suspect it's because you aren't using the dev outputs for these libs — try using `libGL.dev` instead of `libGL`.
