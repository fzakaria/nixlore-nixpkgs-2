From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elements, elementsd: unpin boost
Date: Tue, 11 Jul 2023 20:58:14 +0000
Message-ID: <242906.c1631500117@nixpkgs.nixlore.dev>
In-Reply-To: <242906@nixpkgs.nixlore.dev>
References: <242906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242906#issuecomment-1631500117
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for this is simply to clean up obsolete versions of boost that don't work or require massive patches against the latest versions of other packages. For example, unpatched boost <= 1.80 does not compile with Clang 16.

> The version has been pinned to follow the boost version used in the mainstream.

I'm seeing no sign of pinning boost to 1.75 in their official [install instructions](https://github.com/ElementsProject/elements/blob/master/doc/build-unix.md). Conversely, they require `boost` to be installed system-wide instead of their vendored version, i.e. you'll get 1.78 on Fedora, or 1.81 in a few months' time.
