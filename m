From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny: 0.10.0 -> 0.11.0
Date: Tue, 18 Jul 2023 07:59:03 +0000
Message-ID: <243860.rc1266384829@nixpkgs.nixlore.dev>
In-Reply-To: <243860.rc1266320755@nixpkgs.nixlore.dev>
References: <243860@nixpkgs.nixlore.dev> <243860.rc1266320755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243860#discussion_r1266384829
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
> @@ -30,6 +32,11 @@ rustPlatform.buildRustPackage rec {
>  
>    buildFeatures = lib.optional notificationSupport "desktop-notifications";
>  
> +  checkFlags = [
> +    # flaky test
> +    "--skip=tests::config::parsing_tab_configs"

Hi, I was getting this error on Linux, on Darwin it passes:
```
test tests::init_screen ... ok
test tests::config::parsing_tab_configs ... FAILED
test tests::layout::test_alignment_long_string ... ok
...

failures:

---- tests::config::parsing_tab_configs stdout ----
thread 'tests::config::parsing_tab_configs' panicked at 'assertion failed: `(left == right)`
  left: `Some(TabConfig { ignore: Some(true), notify: Some(Off) })`,
 right: `Some(TabConfig { ignore: Some(true), notify: Some(Mentions) })`', crates/libtiny_tui/src/tests/config.rs:70:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    tests::config::parsing_tab_configs

test result: FAILED. 33 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p libtiny_tui --lib`
```
