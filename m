From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: experiment generating fixed output derivations
Date: Thu, 31 Aug 2023 03:32:18 +0000
Message-ID: <252444.c1700318406@nixpkgs.nixlore.dev>
In-Reply-To: <252444@nixpkgs.nixlore.dev>
References: <252444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252444#issuecomment-1700318406
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#til  

You can ignore the store paths in the string using `builtins.unsafeDiscardStringContext` before using even `builtins.toFile`. Obviously if you use that string in some derivation or something like that, it will not actually download the dependencies because of the string.

Conclusion: the current implementation, if you want to keep the dependency, is still the best.
