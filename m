From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-12-09
Date: Wed, 21 Dec 2022 10:38:57 +0000
Message-ID: <205270.c1361147904@nixpkgs.nixlore.dev>
In-Reply-To: <205270@nixpkgs.nixlore.dev>
References: <205270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205270#issuecomment-1361147904
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`httpie` uses `requests`, an HTTP library, and its tests rely on `responses`, which is a mock library for it. So it makes at least some sense that the test could have started failing when there were no changes to `httpie` itself, and I can hope that the failure is limited to the tests and the tool still works.

Just from looking at the logs, I suspect that https://github.com/getsentry/responses/pull/585 (in 0.22.0).

Here’s one test failure from Hydra:
```
self = <httpie.models.HTTPResponse object at 0x7fffeebbe410>

    @property
    def headers(self):
        try:
            raw = self._orig.raw
            if getattr(raw, '_original_response', None):
                raw_version = raw._original_response.version
            else:
                raw_version = raw.version
        except AttributeError:
            # Assume HTTP/1.1
            raw_version = 11
>       version = {
            9: '0.9',
            10: '1.0',
            11: '1.1',
            20: '2.0',
        }[raw_version]
E       KeyError: 0

httpie/models.py:82: KeyError
----------------------------- Captured stderr call -----------------------------

http: error: KeyError: 0
```
There, `self._orig` is a `requests.Response` normally and a `responses.Response` in tests, `self._orig.raw` is a `urllib3.HTTPResponse`, and `self._orig.raw._original_response` is an `http.client.Response` normally, a `responses.OriginalResponseShim` in tests before that PR and a `urllib3.HTTPResponse` after it.

As best as I can tell, `responses.OriginalResponseShim` did not have a `version` attribute at all while `urllib3.HTTPResponse` defaults to (nonsensical) `version=0`.

I should probably go and check if that’s what actually happening, then report this upstream (to `httpie` or `responses`, I’m not sure). But if someone wants to pick that up I’m fine with it as well.

TL;DR: Probably an upstream bug / new version incompatibility limited to the tests.
