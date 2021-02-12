From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox hardware video acceleration failes due to missing kcmp() system call
Date: Fri, 12 Feb 2021 14:55:27 +0000
Message-ID: <112082.c778243260@nixpkgs.nixlore.dev>
In-Reply-To: <112082@nixpkgs.nixlore.dev>
References: <112082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112082#issuecomment-778243260
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could just backport the patch ourselves, but since we don't really do that kind of thing AFAIK, we can just enable `CHECKPOINT_RESTORE` and maybe think about disabling it again, when an upstream stable kernel doesn't need it for `kcmp()` anymore.

Do we have any defined processes on how do decide on kernel config or is it as ad-hoc as everything else?
