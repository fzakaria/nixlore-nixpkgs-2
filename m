From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.protoc-gen-ts: init at 2.9.1
Date: Tue, 10 Oct 2023 19:59:12 +0000
Message-ID: <256170.c1756135856@nixpkgs.nixlore.dev>
In-Reply-To: <256170@nixpkgs.nixlore.dev>
References: <256170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256170#issuecomment-1756135856
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test failure in a dependent `lighthouse` package on aarch64 looks unrelated, probably flaky:

```
error: builder for '/nix/store/h50scxq9sr0m6gw55qvj0snwvs76q8zl-lighthouse-4.1.0.drv' failed with exit code 101;
       last 10 log lines:
       >  right: `[]`', beacon_node/network/src/subnet_service/tests/mod.rs:390:13
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     subnet_service::tests::attestation_service::test_same_subnet_unsubscription
       >
       > test result: FAILED. 44 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 25.53s
```

All tests passed for the same package on x86_64.
