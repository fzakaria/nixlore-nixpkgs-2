From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal-cli: Fix Darwin builds with sandbox enabled
Date: Tue, 11 Jul 2023 18:52:40 +0000
Message-ID: <242721.c1631348798@nixpkgs.nixlore.dev>
In-Reply-To: <242721@nixpkgs.nixlore.dev>
References: <242721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242721#issuecomment-1631348798
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot reproduce either succeeding with only `__darwinAllowLocalNetworking = true`, they both have the same dep that causes the `/etc/protocols` access failure.

You're right, I just checked again. Adding `__darwinAllowLocalNetworking` does remove this log message:
```
Upserted cluster localhost:7233
current-env: tctl-test-env
--- FAIL: Test_fetchCACertFromUrl (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
```
but still runs into the same error. I jumped the gun there, sorry for the noise!
