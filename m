From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cfn-lint: future-proof tests for date impurity issues
Date: Fri, 01 Jan 2021 21:04:00 +0000
Message-ID: <108079.c753382230@nixpkgs.nixlore.dev>
In-Reply-To: <108079@nixpkgs.nixlore.dev>
References: <108079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108079#issuecomment-753382230
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked master after the merge of #105658, and although it currently passes, the tests are going to fail 6 months from now because of an embedded date check that will trigger then. 

(Tested with
```
  checkPhase = ''
    PATH=$out/bin:$PATH ${libfaketime}/bin/faketime "2021-07-01 20:30:00" pytest -k "not test_update_docs"
  '';
```
)

I'll rebase this PR against master to disable those particular tests again.
