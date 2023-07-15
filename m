From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: Set ZERO_AR_DATE and re-enable LC_UUID on Darwin
Date: Sat, 15 Jul 2023 18:37:20 +0000
Message-ID: <188347.c1636852594@nixpkgs.nixlore.dev>
In-Reply-To: <188347@nixpkgs.nixlore.dev>
References: <188347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188347#issuecomment-1636852594
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even though llvm-ar zeroes out dates, not every package invokes it?

I don’t think anything is reverting back to `ar` from cctools (yet?), so everything should be invoking it. It doesn’t hurt to include the environment variable just in case though.

Edit: Also, I didn’t notice that ld64 also respects this variable. It’s worth setting for that as well.
