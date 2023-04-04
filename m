From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: binaries return an empty string for `runtime.GOROOT()`
Date: Tue, 04 Apr 2023 23:15:41 +0000
Message-ID: <224701.c1496712709@nixpkgs.nixlore.dev>
In-Reply-To: <224701@nixpkgs.nixlore.dev>
References: <224701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224701#issuecomment-1496712709
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a result of the program being compiled with the `-trimpath` argument. This can be disabled by passing `allowGoReference` to `buildGoModule`. Having `allowGoReference = false` is desirable so that Go programs' closures don't include the Go compiler by default.
