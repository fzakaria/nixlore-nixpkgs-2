From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc wrapper passes incorrectly escaped arguments to clang
Date: Fri, 14 Apr 2023 14:24:38 +0000
Message-ID: <226034.c1508634939@nixpkgs.nixlore.dev>
In-Reply-To: <226034@nixpkgs.nixlore.dev>
References: <226034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226034#issuecomment-1508634939
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of this is to create a [file that clang reads](https://llvm.org/docs/CommandLine.html#response-files) and inserts into argv. The strings in the file are not interpreted by the shell and the only reason to use %q is to create strings that "can be reused as shell input". So I think that must mean that it's just completely unnecessary and it should be replaced with echo or %s?
It also looks like [ld-wrapper](https://github.com/NixOS/nixpkgs/blob/cf4b4ea59039b689f11413dccacff7b19a6e7e91/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L257) has the same problem
