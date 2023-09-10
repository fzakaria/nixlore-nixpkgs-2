From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: init at 0.2.0
Date: Sun, 10 Sep 2023 08:20:13 +0000
Message-ID: <218422.c1712749312@nixpkgs.nixlore.dev>
In-Reply-To: <218422@nixpkgs.nixlore.dev>
References: <218422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218422#issuecomment-1712749312
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With version 0.2.0 at least one of the tests is failing with SIGSEGV.

```
Caused by:
  process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/rosenpass-68cd96ed62689f5a --test-threads=16` (signal: 11, SIGSEGV: invalid memory reference)
error: builder for '/nix/store/imx4vng4905qc8pmzb9p2phg0q32mnkk-rosenpass-0.2.0.drv' failed with exit code 101;
       last 10 log lines:
       > test coloring::test::sodium_malloc ... ok
       > test coloring::test::secret_memory_pool_drop ... ok
       > test config::test::test_simple_cli_parse ... ok
       > test msgs::test_constants::biscuit_ct_len ... ok
       > test msgs::test_constants::biscuit_pt_len ... ok
       > test msgs::test_constants::sodium_keysize ... ok
       > error: test failed, to rerun pass `--lib`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/rosenpass-68cd96ed62689f5a --test-threads=16` (signal: 11, SIGSEGV: invalid memory reference)
       For full logs, run 'nix log /nix/store/imx4vng4905qc8pmzb9p2phg0q32mnkk-rosenpass-0.2.0.drv'.

```
