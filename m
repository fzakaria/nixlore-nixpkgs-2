From: "bradzacher" <bradzacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NodeJS + Linux - IPC via webpack thread-loader is incorrectly received
Date: Mon, 17 Jul 2023 00:29:10 +0000
Message-ID: <243374.c1637233142@nixpkgs.nixlore.dev>
In-Reply-To: <243374@nixpkgs.nixlore.dev>
References: <243374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243374#issuecomment-1637233142
X-GitHub-Login: bradzacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating further - it appears that nodejs builds each nodejs versions with specific versions of libuv. eg https://github.com/nodejs/node/blob/v18.16.1/deps/uv/include/uv/version.h#L33-L35
Which would be my local version uses 1.42.2.

It looks like Node v20.3.0 it is the first version to be built against libuv v1.45.0
https://github.com/nodejs/node/blob/v20.3.0/deps/uv/include/uv/version.h#L33-L35
