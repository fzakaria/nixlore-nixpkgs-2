From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Init at 8.1.1
Date: Mon, 20 Dec 2021 13:15:53 +0000
Message-ID: <147411.c997915483@nixpkgs.nixlore.dev>
In-Reply-To: <147411@nixpkgs.nixlore.dev>
References: <147411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147411#issuecomment-997915483
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `top_srcdir` points to the extension source directory, not the toplevel PHP source directory. I don't know enough about autotools, but maybe this extension was not intended to be built separately?

Regardless, this looks like a simple dependency to help with development of PHP itself, and does not matter for our build. Maybe we can just patch it out?

I did this, and it builds, but not sure if it's the correct way to go about it: https://github.com/stephank/nixpkgs/commit/cf7f4c058e822ee8eeaa2120c45f04b5b460a5db
