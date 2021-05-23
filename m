From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geojson-client: 0.5 -> 0.6
Date: Sun, 23 May 2021 12:43:36 +0000
Message-ID: <124144.c846557451@nixpkgs.nixlore.dev>
In-Reply-To: <124144@nixpkgs.nixlore.dev>
References: <124144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124144#issuecomment-846557451
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is caused by `pywemo`:

```bash
builder for '/nix/store/07k0rqcddbliwrbkw42v1ys66k5anprs-python3.8-pywemo-0.6.4.drv' failed with exit code 1; last 10 log lines:
  tests/ouimeaux_device/test_bridge.py:53: AssertionError
  =============================== warnings summary ===============================
  pywemo/ouimeaux_device/api/service.py:61
    /build/source/pywemo/ouimeaux_device/api/service.py:61: DeprecationWarning: Using 'method_whitelist' with Retry is deprecated and will be removed in v2.0. Use 'allowed_methods' instead
      retries = urllib3.Retry(
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/ouimeaux_device/test_bridge.py::test_bridge_getdevicestatus - As...
  ================== 1 failed, 115 passed, 1 warning in 24.44s ===================
```
