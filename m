From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gigalixir: init 1.2.3
Date: Thu, 23 Sep 2021 20:42:01 +0000
Message-ID: <139212.c926138186@nixpkgs.nixlore.dev>
In-Reply-To: <139212@nixpkgs.nixlore.dev>
References: <139212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139212#issuecomment-926138186
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
builder for '/nix/store/xafbna5861brq4l8qp6hixjd1ms9py1z-gigalixir-1.2.3.drv' failed with exit code 1; last 10 log lines:
      resp = self.send(prep, **send_kwargs)
    File "/nix/store/cvv6agb0fs9cp9bpqcivm3zkp50a4baq-python3.8-requests-2.26.0/lib/python3.8/site-packages/requests/sessions.py", line 655, in send
      r = adapter.send(request, **kwargs)
    File "/nix/store/cvv6agb0fs9cp9bpqcivm3zkp50a4baq-python3.8-requests-2.26.0/lib/python3.8/site-packages/requests/adapters.py", line 516, in send
      raise ConnectionError(e, request=request)
  requests.exceptions.ConnectionError: HTTPSConnectionPool(host='api.rollbar.com', port=443): Max retries exceeded with url: /api/1/item/ (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x10515caf0>: Failed to establish a new connection: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1131)'))
  ERROR    gigalixir-cli:__init__.py:88 ('Connection aborted.', OSError(57, 'Socket is not connected'))
  =========================== short test summary info ============================
  FAILED test/test_gigalixir.py::test_rollback_without_version - assert '' == '...
  ========================= 1 failed, 53 passed in 1.56s =========================
```
Not sure why this doesn't fail on linux (doesn't run?).
