From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: h-raylib: Raylib bindings for Haskell
Date: Fri, 04 Nov 2022 23:09:21 +0000
Message-ID: <197407.c1304327458@nixpkgs.nixlore.dev>
In-Reply-To: <197407@nixpkgs.nixlore.dev>
References: <197407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197407#issuecomment-1304327458
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that would also work, but I don't think it is the correct fix. You don't depend on `Xext` directly, do you, @Anut-py? It seems to me that it is only pulled in via the `XInput2.h` header. In that case your package should not be responsible for tracking the header dependencies of libs you depend on.

The warnings seem to be fixable (with glibc at least) by passing `-D_GNU_SOURCE` to the C compiler.
