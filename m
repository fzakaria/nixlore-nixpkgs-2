From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: outdated runner fails silently
Date: Mon, 16 Aug 2021 15:28:16 +0000
Message-ID: <120263.c899602648@nixpkgs.nixlore.dev>
In-Reply-To: <120263@nixpkgs.nixlore.dev>
References: <120263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120263#issuecomment-899602648
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having just run into something like this myself (in an issue that #133698 should fix), I think reworking the gh runner to run in an FHS userenv might be the right choice. Github won't budge on the requirement for the runner to auto-update & the current stance silently breaks people's setups - FHS userenvs seem to be the exact solution for software like that.
