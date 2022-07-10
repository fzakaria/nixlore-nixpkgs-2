From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] moltenvk: refactor, update, and fix breakage
Date: Sun, 10 Jul 2022 23:24:13 +0000
Message-ID: <180988.c1179822265@nixpkgs.nixlore.dev>
In-Reply-To: <180988@nixpkgs.nixlore.dev>
References: <180988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180988#issuecomment-1179822265
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ddnet failure on x86_64-darwin is due to needing the 11.0 SDK. I can set it up to build with the 11.0 SDK, but it fails because `libGLU` is pulling in the 10.12 SDK via its `propagatedBuildInputs`. I have a fix, but it depends on #180931. I’ll be dropping the `ddnet` change for now and resubmitting once the other PR is merged.
