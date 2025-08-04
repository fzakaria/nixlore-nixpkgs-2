From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Mon, 04 Aug 2025 18:23:37 +0000
Message-ID: <146608.c3151900877@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3151900877
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you blindly commit you're risking committing something where a check failed. If you decide to implement that, you'll have to know which tool behaves with 100% guarante of only formatting when it fails, which they don't.

Not sure I follow. When I run `treefmt`, it will fix everything it can and *only* fail with exit code != 0 if any problem remains that is not auto-fixable.

The same thing will happen to the pre-commit hook: It will fix everything it can automatically, but if there's something that needs to be taken care of manually, it will fail, thus stopping the commit. No risk to commit something that would fail treefmt.

Yes, tools need to behave in a certain sane way, but the requirements are pretty simple, see https://treefmt.com/v2.3/reference/formatter-spec/
