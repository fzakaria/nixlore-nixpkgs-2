From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: add callFile to make it more convenient to call files
Date: Sun, 12 Feb 2023 23:25:26 +0000
Message-ID: <215751.c1427162282@nixpkgs.nixlore.dev>
In-Reply-To: <215751@nixpkgs.nixlore.dev>
References: <215751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215751#issuecomment-1427162282
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is awesome, but we need to be really really careful not to trip over https://github.com/NixOS/nixpkgs/issues/216083 -- there are a lot of calls here where both the `callPackage` site and the package being called have a default argument, and nixpkgs does the opposite of what is most obvious when that happens.

If there is a way to invert the priority (callsite supersedes callee), I think `callFile` should use the inverted priority.  I will investigate that.
