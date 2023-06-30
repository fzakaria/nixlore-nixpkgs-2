From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flowgger: init at 0.3.1
Date: Fri, 30 Jun 2023 05:10:30 +0000
Message-ID: <240629.rc1247442552@nixpkgs.nixlore.dev>
In-Reply-To: <240629.rc1247353071@nixpkgs.nixlore.dev>
References: <240629@nixpkgs.nixlore.dev> <240629.rc1247353071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240629#discussion_r1247442552
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flowgger/default.nix b/pkgs/tools/misc/flowgger/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    capnproto
> +  ];
> +
> +  buildInputs = [ openssl ];
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  # test failed

This is the error message.
```
failures:

---- flowgger::encoder::ltsv_encoder::test_ltsv_full_encode_multiple_sd stdout ----
thread 'flowgger::encoder::ltsv_encoder::test_ltsv_full_encode_multiple_sd' panicked at 'assertion failed: `(left == right)`
  left: `"a:b\tc:123456\ta2:b2\tc2:123456\thost:testhostname\ttime:1691320524\tmessage:some test message\tfull_message:<23>Aug  6 11:15:24 testhostname appname[69]: 42 [someid a=\"b\" c=\"123456\"][someid2 a2=\"b2\" c2=\"123456\"] some test message\tlevel:7\tfacility:2\tappname:appname\tprocid:69\tmsgid:42"`,
 right: `"a:b\tc:123456\ta2:b2\tc2:123456\thost:testhostname\ttime:1659784524\tmessage:some test message\tfull_message:<23>Aug  6 11:15:24 testhostname appname[69]: 42 [someid a=\"b\" c=\"123456\"][someid2 a2=\"b2\" c2=\"123456\"] some test message\tlevel:7\tfacility:2\tappname:appname\tprocid:69\tmsgid:42"`', src/flowgger/encoder/ltsv_encoder.rs:196:5

---- flowgger::encoder::ltsv_encoder::test_ltsv_full_encode_no_sd stdout ----
thread 'flowgger::encoder::ltsv_encoder::test_ltsv_full_encode_no_sd' panicked at 'assertion failed: `(left == right)`
  left: `"host:testhostname\ttime:1691320524\tmessage:some test message\tfull_message:<23>Aug  6 11:15:24 testhostname appname[69]: 42 - some test message\tlevel:7\tfacility:2\tappname:appname\tprocid:69\tmsgid:42"`,
 right: `"host:testhostname\ttime:1659784524\tmessage:some test message\tfull_message:<23>Aug  6 11:15:24 testhostname appname[69]: 42 - some test message\tlevel:7\tfacility:2\tappname:appname\tprocid:69\tmsgid:42"`', src/flowgger/encoder/ltsv_encoder.rs:156:5


failures:
    flowgger::encoder::ltsv_encoder::test_ltsv_full_encode_multiple_sd
    flowgger::encoder::ltsv_encoder::test_ltsv_full_encode_no_sd

test result: FAILED(B. 87 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.30s
```
