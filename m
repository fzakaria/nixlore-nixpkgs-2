From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically mark packages broken
Date: Thu, 04 Aug 2022 18:42:42 +0000
Message-ID: <185049.c1205634221@nixpkgs.nixlore.dev>
In-Reply-To: <185049@nixpkgs.nixlore.dev>
References: <185049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185049#issuecomment-1205634221
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After using this system for about a year or so, the biggest pain point is that Hydra is quite flaky, especially for darwin and aarch64-linux builds. It is very common for us to see build failures on darwin and aarch64-linux that are fixed just by restarting the build on Hydra. It is very frustrating (especially as someone who doesn't use other of those systems).

Thanks for mentioning your tools!

I think the way I'd like to address flakiness is to keep track of how long builds are broken and not marking one-offs as broken. If a build consistently fails for > x time, only then it should be marked broken, I think.
