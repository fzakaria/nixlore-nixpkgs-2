From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bazel-watcher
Date: Wed, 10 Jan 2024 16:21:50 +0000
Message-ID: <253706.c1885174879@nixpkgs.nixlore.dev>
In-Reply-To: <253706@nixpkgs.nixlore.dev>
References: <253706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253706#issuecomment-1885174879
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

merge 8c7c922cc7ae240219da83b8cf4a90fa468ff761/https://github.com/NixOS/nixpkgs/pull/231839 introduced a build failure (found via git bisect) which merged this change:

https://github.com/NixOS/nixpkgs/commit/0d8594ef0dea6a07e03c8b37f0d71ea3490ac991

Reverting it on master makes it work but

* also reverts bazel-watcher to an older version.
* AND only works if the `fetchAttrs.sha256` is set. I assume it will not actually call the updated fetch logic at all since it just uses the fetched dependencies from the cache.

Maybe [divanorama](https://github.com/NixOS/nixpkgs/commits?author=divanorama) can help out fixing it...
