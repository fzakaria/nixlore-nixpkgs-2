From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: init at 2.9.0
Date: Thu, 24 Dec 2020 17:59:11 +0000
Message-ID: <107454.c750936476@nixpkgs.nixlore.dev>
In-Reply-To: <107454@nixpkgs.nixlore.dev>
References: <107454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107454#issuecomment-750936476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well pretty much nothing works for me on this machine with darwin's sandbox enabled, so I can't really test that. I'd rather not disable _all_ the tests on darwin - do the failures give any indication of which tests the failures are in?

Yeah it gave but 402 is almost everything so we might just disable all.

Edit:

```
Ran 402 of 402 Specs in 1.547 seconds
```

It is everything.


```
•! Panic in Spec Setup (BeforeEach) [0.001 seconds]
Import [BeforeEach]
code.cloudfoundry.org/credhub-cli/commands_test/import_test.go:10
  when importing an ssh type with key public_key_fingerprint
  code.cloudfoundry.org/credhub-cli/commands_test/import_test.go:187
    when importing yaml
    code.cloudfoundry.org/credhub-cli/commands_test/import_test.go:188
      ignore public_key_fingerprint
      code.cloudfoundry.org/credhub-cli/commands_test/import_test.go:189

      Test Panicked
      httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
      net/http/httptest/server.go:71
```
