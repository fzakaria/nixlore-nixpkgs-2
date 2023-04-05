From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: binaries return an empty string for `runtime.GOROOT()`
Date: Wed, 05 Apr 2023 16:06:49 +0000
Message-ID: <224701.c1497756228@nixpkgs.nixlore.dev>
In-Reply-To: <224701@nixpkgs.nixlore.dev>
References: <224701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224701#issuecomment-1497756228
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It uses the GOROOT environment variable, if set at process start, or else the root used during the Go build. 

Yep either drop `-trimpath` or provide a `GOROOT` env var either when running the command or use a wrapper.

---

Although in this case I think this a bug that go-swag needs to resolve. It should check if the GOROOT function actually gives a value & not just ignore everything. Then it wouldn't matter if we're using `-trimpath`
