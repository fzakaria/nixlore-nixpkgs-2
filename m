From: "michel-slm" <michel-slm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 6.0.13 -> 6.1.7
Date: Mon, 26 Apr 2021 23:52:21 +0000
Message-ID: <120801.c827212423@nixpkgs.nixlore.dev>
In-Reply-To: <120801@nixpkgs.nixlore.dev>
References: <120801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120801#issuecomment-827212423
X-GitHub-Login: michel-slm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the person who wrote that Fedora spec and some associated upstream Eternal Terminal cmake fixes:
- Sentry is a third party logging library; it does not support some architectures (on Fedora's side: ppc64le and s390x; turns out it also does not support macOS)
- With vcpkg (that comes from Microsoft, https://github.com/microsoft/vcpkg) you can't do an offline build (at least, not without making some other changes)

We don't disable crash log on Fedora but I suspect it's a similar issue.

Sentry (and maybe Crashlog?) likely can be enabled on Linux though, can it be disabled conditionally only for the macOS build?
