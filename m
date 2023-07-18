From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: assertion '(final).hasSharedLibraries' failed
Date: Tue, 18 Jul 2023 06:17:51 +0000
Message-ID: <244045.c1639559220@nixpkgs.nixlore.dev>
In-Reply-To: <244045@nixpkgs.nixlore.dev>
References: <244045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244045#issuecomment-1639559220
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was my fault.

The fix is: https://github.com/NixOS/nixpkgs/pull/244118

Unfortunately we can't provide useful error messages when people use sub-attributes of `{host,target,build}Platform`, because it is expected that you can compare two `*Platform` attrsets using `==`, which will force the `throw "error message"`.

We should probably move anything fallible (like `extensions.sharedLibrary`) out of these `*Platform` attrsets, so we can provide useful error messages instead of just returning `null`.
