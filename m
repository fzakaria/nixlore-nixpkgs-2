From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on slow ./configure
Date: Wed, 11 May 2022 04:30:52 +0000
Message-ID: <172133.c1123174711@nixpkgs.nixlore.dev>
In-Reply-To: <172133@nixpkgs.nixlore.dev>
References: <172133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172133#issuecomment-1123174711
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should look into `config.site` it is actually intended for this, while trying to manually operate on the autoconf cache is not.

I'm not trying to discourage optimization with autoconf, because there's a lot of good potential there, but because of how M4 macros are vendored and frequently patched, the cache's values and usage are not meant to be "standardized".

A `config.site` file on the other hand IS intended for this.

If there's anything I can do to help here let me know, I maintain `libtool` and necessarily need to know a lot of the autoconf internals.
