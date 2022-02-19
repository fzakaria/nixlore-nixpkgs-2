From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.4.4 -> 2.4.5
Date: Sat, 19 Feb 2022 18:07:17 +0000
Message-ID: <160826.c1046074523@nixpkgs.nixlore.dev>
In-Reply-To: <160826@nixpkgs.nixlore.dev>
References: <160826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160826#issuecomment-1046074523
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `perlPackages.XMLParser` is broken by 62b1a57752816207137e3f7f8c1167c80eb08965 `expat: 2.4.4 -> 2.4.5 (security)`:

```
$ nix build -f. perlPackages.XMLParser -L
...
perl5.34.0-XML-Parser> #   Failed test at t/decl.t line 86.
perl5.34.0-XML-Parser> #          got: '((bar|foo|xyz+),bar)'
perl5.34.0-XML-Parser> #     expected: '((bar|foo|xyz+),zebra*)'
perl5.34.0-XML-Parser> #   Failed test at t/decl.t line 95.
perl5.34.0-XML-Parser> #          got: 'bar'
perl5.34.0-XML-Parser> #     expected: 'zebra'
perl5.34.0-XML-Parser> #   Failed test at t/decl.t line 96.
perl5.34.0-XML-Parser> #          got: undef
perl5.34.0-XML-Parser> #     expected: '*'
perl5.34.0-XML-Parser> # Looks like you failed 3 tests of 40.
```
