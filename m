From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: init at 0.7.1
Date: Fri, 21 Apr 2023 00:33:00 +0000
Message-ID: <226992.rc1173199652@nixpkgs.nixlore.dev>
In-Reply-To: <226992.rc1173182453@nixpkgs.nixlore.dev>
References: <226992@nixpkgs.nixlore.dev> <226992.rc1173182453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226992#discussion_r1173199652
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ukmm/default.nix b/pkgs/applications/emulators/ukmm/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +        "egui_dock-0.2.1" = "sha256-gGIO0boXKxLu0ABDH/uJhEZEoE/ql8E65LRmr0Xhv3s=";
> +        "junction-0.2.0" = "sha256-6+pPp5wG1NoIj16Z+OvO4Pvy0jnQibn/A9cTaHAEVq4=";
> +        "msbt-0.1.1" = "sha256-PtBs60xgYrwS7yPnRzXpExwYUD3azIaqObRnnJEL5dE=";
> +        "msyt-1.2.1" = "sha256-aw5whCoQBhO0u9Fx2rTO1sRuPdGnAAlmPWv5q8CbQcI=";
> +      };
> +  };
> +
> +  doCheck = false;

```
...
...
...
     Compiling ukmm v0.7.1 (/build/source)
      Finished release [optimized] target(s) in 1m 21s
       Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/ukmm-681b477a3355b37b)
   
  running 1 test
  test gui::tasks::tests::remerge ... FAILED
   
  failures:
   
  ---- gui::tasks::tests::remerge stdout ----
  thread 'gui::tasks::tests::remerge' panicked at 'called `Result::unwrap()` on an `Err` value: Failed to initialize mod manager at `crates/uk-manager/src/core.rs@21:44`
   
  Caused by:
      0: failed to create directory `/homeless-shelter/.local/share/ukmm/wiiu/profiles/Default`
      1: Permission denied (os error 13)', src/gui/tasks.rs:541:54
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
   
   
  failures:
      gui::tasks::tests::remerge
   
  test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
   
  error: test failed, to rerun pass `--bin ukmm`
```
