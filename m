From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apko: 0.4.0 -> 0.8.0
Date: Fri, 26 May 2023 10:13:25 +0000
Message-ID: <228007.c1564157747@nixpkgs.nixlore.dev>
In-Reply-To: <228007@nixpkgs.nixlore.dev>
References: <228007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228007#issuecomment-1564157747
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the diff again and sounds like story here is not that complex - the `TestInitKeyring` test moved from [`pkg/apk/apk_unit_test.go`](https://github.com/chainguard-dev/apko/blob/v0.4.0/pkg/apk/apk_unit_test.go#L70) to [`pkg/apk/impl/implementation_test.go`](https://github.com/chainguard-dev/apko/blob/v0.8.0/pkg/apk/impl/implementation_test.go#L119), that's all :joy:  

But `pkg/apk/impl/implementation_test.go` [is gone in latest main](https://github.com/chainguard-dev/apko/commit/1f58b65f4778ec06145a88070cf2494ff102041d), I decide I will not be nitpick here, on the next bump hopefully we should be able to drop the `preCheck` again, let's see.

Btw doCheck defaults to true in `buildGoModule` so it's probably okay not to explicitly set that.
