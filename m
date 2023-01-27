From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitsign: 0.4.1 -> 0.6.0
Date: Fri, 27 Jan 2023 22:24:58 +0000
Message-ID: <213028.c1407137226@nixpkgs.nixlore.dev>
In-Reply-To: <213028@nixpkgs.nixlore.dev>
References: <213028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213028#issuecomment-1407137226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on aarch64-linux.

Failing test on aarch64-darwin:
```
gitsign-aarch64-darwin> running tests
gitsign-aarch64-darwin> ok      github.com/sigstore/gitsign/internal/attest     0.327s
gitsign-aarch64-darwin> ok      github.com/sigstore/gitsign/internal/cache      0.233s
gitsign-aarch64-darwin> ?       github.com/sigstore/gitsign/internal/commands/attest    [no test files]
gitsign-aarch64-darwin> ok      github.com/sigstore/gitsign/internal/commands/show      0.160s
gitsign-aarch64-darwin> ok      github.com/sigstore/gitsign/internal/config     0.147s
gitsign-aarch64-darwin> --- FAIL: TestVerifyChain (0.02s)
gitsign-aarch64-darwin>     verify_test.go:171: expected x509.UnknownAuthorityError, got x509: OSStatus -26276
gitsign-aarch64-darwin> FAIL
gitsign-aarch64-darwin> FAIL    github.com/sigstore/gitsign/internal/fork/ietf-cms      0.816s
gitsign-aarch64-darwin> FAIL
```

Same test failure on x86_64-darwin:

````
gitsign-x86_64-darwin> running tests
gitsign-x86_64-darwin> ok      github.com/sigstore/gitsign/internal/attest     1.508s
gitsign-x86_64-darwin> ok      github.com/sigstore/gitsign/internal/cache      0.697s
gitsign-x86_64-darwin> ?       github.com/sigstore/gitsign/internal/commands/attest    [no test files]
gitsign-x86_64-darwin> ok      github.com/sigstore/gitsign/internal/commands/show      0.621s
gitsign-x86_64-darwin> ok      github.com/sigstore/gitsign/internal/config     0.495s
gitsign-x86_64-darwin> --- FAIL: TestVerifyChain (0.03s)
gitsign-x86_64-darwin>     verify_test.go:171: expected x509.UnknownAuthorityError, got x509: OSStatus -26276
gitsign-x86_64-darwin> FAIL
gitsign-x86_64-darwin> FAIL    github.com/sigstore/gitsign/internal/fork/ietf-cms      1.255s
gitsign-x86_64-darwin> FAIL
````
