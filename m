From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox hardware video acceleration failes due to missing kcmp() system call
Date: Fri, 12 Feb 2021 02:29:07 +0000
Message-ID: <112082.c777927690@nixpkgs.nixlore.dev>
In-Reply-To: <112082@nixpkgs.nixlore.dev>
References: <112082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112082#issuecomment-777927690
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coincidentally, upstream seems to be changing `kcmp()` to be available without `CHECKPOINT_RESTORE`. See https://lwn.net/Articles/845448 (only freely available on February 25) or just look at the patchset: https://lwn.net/ml/linux-kernel/20210205220012.1983-1-chris@chris-wilson.co.uk/

This isn't to say that we shouldn't enable `CHECKPOINT_RESTORE`, just that it might not be necessary in the long run.
