From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.wrappers` pull in c compiler even if it's not needed
Date: Wed, 29 Dec 2021 12:47:21 +0000
Message-ID: <152570.c1002577995@nixpkgs.nixlore.dev>
In-Reply-To: <152570@nixpkgs.nixlore.dev>
References: <152570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152570#issuecomment-1002577995
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: this was added in https://github.com/NixOS/nixpkgs/commit/fb6d63f3fdd95a5468d43a0693c8ca7c1894363f.

I'm not sure why a cc would be needed at runtime: it does not contain any shared objects or configuration files.
I `strace`'d a wrapper and I only see it ever accessing `libc.so.6` before executing the real binary.
