From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Tue, 12 Apr 2022 09:34:54 +0000
Message-ID: <168327.c1096449627@nixpkgs.nixlore.dev>
In-Reply-To: <168327@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#issuecomment-1096449627
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is quite simple, if `{ __functor = ... }` is the last value to be evaluated, `__functor` will be replaced by `<unevaluated>` thus breaking `isFunction`.

Currently preparing a patch to fix this.
