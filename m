From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.0.1 -> 8.1.1
Date: Sun, 28 May 2023 15:56:35 +0000
Message-ID: <232531.c1566182945@nixpkgs.nixlore.dev>
In-Reply-To: <232531@nixpkgs.nixlore.dev>
References: <232531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232531#issuecomment-1566182945
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ngtcp2 certainly does suffer from incompatible changes coming relatively often (on most of minor-number bumps IIRC).  That's why I separated `ngtcp2-gnutls` which is only directly used by `knot-dns` and thus can be updated in lock-step.

Maybe we should start keeping `ngtcp2` + `nghttp3` on the versions needed by our current `curl`?  (fortunately, `curlHTTP3` seems to be the only consumer right now)
