From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] syncyomi: 1.1.8 -> 1.9.1
Date: Sun, 13 Dec 2026 16:51:22 +0000
Message-ID: <601881.c7676301458@nixpkgs.nixlore.dev>
In-Reply-To: <601881@nixpkgs.nixlore.dev>
References: <601881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601881#issuecomment-7676301458
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  syncyomi> --- FAIL: TestServer_EventStreamEndsWhenThePasswordChanges (0.00s)
>  syncyomi> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]


`TestServer_EventStreamEndsWhenThePasswordChanges` uses `httptest.NewServer` (`bind [::1]:0`), which the Darwin sandbox blocks. Setting `__darwinAllowLocalNetworking = true;` should fix it.
