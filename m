From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-rerunfailures: 9.1.1 -> 10.1
Date: Wed, 07 Jul 2021 09:50:05 +0000
Message-ID: <129179.c875461521@nixpkgs.nixlore.dev>
In-Reply-To: <129179@nixpkgs.nixlore.dev>
References: <129179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-875461521
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how the `intake` builds failed in [my second `nixpkgs-review pr 129179` run](https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-874982536):

```
builder for '/nix/store/w308xddgf8zym02p72zcn7gwd23wg134-python3.8-intake-0.6.2.drv' failed with exit code 1; last 10 log lines:
  intake/cli/server/tests/test_server.py::TestServerV1Source::test_read_part_compressed
  intake/cli/server/tests/test_server.py::TestServerV1Source::test_read_partition
    /nix/store/6rqnw2imq3fn9hbc6irlpqiwzrk6ls64-python3.8-tornado-6.1/lib/python3.8/site-packages/tornado/testing.py:98: FutureWarning: 'pyarrow.deserialize' is deprecated as of 2.0.0 and will be removed in a future version. Use pickle or the pyarrow IPC functionality instead.
      result = self.orig_method(*args, **kwargs)
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  ERROR intake/cli/server/tests/test_server.py::test_port_flag - ValueError: po...
  ERROR intake/cli/server/tests/test_server.py::test_address_flag - ValueError:...
  = 424 passed, 13 skipped, 19 deselected, 12 warnings, 2 errors in 575.62s (0:09:35) =
```
```
builder for '/nix/store/z7li3jxdi3vv9crcm4kjn2c33mcg40wk-python3.9-intake-0.6.2.drv' failed with exit code 1; last 10 log lines:
  intake/cli/server/tests/test_server.py::TestServerV1Source::test_read_part_compressed
  intake/cli/server/tests/test_server.py::TestServerV1Source::test_read_partition
    /nix/store/g8kpsgf1b1dn23qmkkx68843ap8l62z0-python3.9-tornado-6.1/lib/python3.9/site-packages/tornado/testing.py:98: FutureWarning: 'pyarrow.deserialize' is deprecated as of 2.0.0 and will be removed in a future version. Use pickle or the pyarrow IPC functionality instead.
      result = self.orig_method(*args, **kwargs)
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  ERROR intake/cli/server/tests/test_server.py::test_port_flag - ValueError: po...
  ERROR intake/cli/server/tests/test_server.py::test_address_flag - ValueError:...
  = 424 passed, 13 skipped, 19 deselected, 12 warnings, 2 errors in 640.93s (0:10:40) =
```

/cc @costrouc as maintainer of `python3Packages.intake`.
