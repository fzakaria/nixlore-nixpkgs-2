From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Wed, 05 Oct 2022 14:31:16 +0000
Message-ID: <189676.c1268518473@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1268518473
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to resolve conflicts. The [failure](https://logs.nix.ci/logfile/nixos/nixpkgs.189676/dca5d82a-d384-48ab-b255-4cd435191024) seems to be unrelated, and the tests (`systemd`, `systemd-initrd-luks-tpm2`, `systemd-initrd-luks-fido2`) do succeed on the [cryptsetup-master](https://github.com/zhaofengli/nixpkgs/commits/4b00eacbb8bd00dc08b6ebef6d220b3d8e49ecb4) branch.

```
error: builder for '/nix/store/xpw7xrlq6gs8zm2cz071z45s6wbh1jxp-python3.10-eventlet-0.33.1.drv' failed with exit code 1;
       last 10 log lines:
       >   /build/source/eventlet/greenthread.py:221: DeprecationWarning: capitalize_response_headers is disabled.
       >    Please, make sure you know what you are doing.
       >    HTTP headers names are case-insensitive per RFC standard.
       >    Most likely, you need to fix HTTP parsing in your client software.
       >     result = function(*args, **kwargs)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/patcher_test.py::test_fork_after_monkey_patch - AssertionError: ...
       > = 1 failed, 562 passed, 120 skipped, 17 deselected, 2483 warnings in 113.06s (0:01:53) =
       For full logs, run 'nix log /nix/store/xpw7xrlq6gs8zm2cz071z45s6wbh1jxp-python3.10-eventlet-0.33.1.drv'.
```
