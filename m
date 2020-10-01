From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Thu, 01 Oct 2020 05:24:48 +0000
Message-ID: <98915.c701893569@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#issuecomment-701893569
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now implemented this PR as a setup hook. I did not add it to the common Python `setup-hook.sh` because the environment variables are cpython specific and because I needed access to cpython's `$out`, which cannot be done easily if the setup hook is defined in a separate derivation. To get the sysconfigdata module on `PYTHONPATH`, I moved it to `site-packages`.

Also, this PR now fixes #50925.
