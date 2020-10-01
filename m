From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Thu, 01 Oct 2020 12:07:36 +0000
Message-ID: <94011.c702089589@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-702089589
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current implementation violates this:

Yes, this is known and the main reason why this issue exists.
Though `man 5 hostname` (form systemd) is a better reference as Linux only supports up to 64 characters for the entire hostname (including the terminating newline).

> Are there reasons for this implementation?

The main discussion was in #76542 (but also #94022 and this issue).

> I'd rather restrict this particular thread just to the question whether it should/can contain dots.

Yeah, I completely agree. The Linux kernel network node hostname can contain dots and this issue is about whether we want to allow this using `networking.hostName` or not. The reason why it currently isn't allowed is because we have `networking.domain` for this (and because it isn't recommended to use a FQDN, etc.).

Personally I feel like a grace period with a warning might've been a safer choice but this also comes it's own downsides.

Anyway, basically this issue lacks feedback (e.g. from beta testes) for why this is a real problem (i.e. not I used a FQDN for `networking.hostName` and now this doesn't work anymore / sucks; instead we're interested why the combination of `networking.hostName` and `networking.domain` doesn't work as a replacement [e.g. `sysctl kernel.hostname` should still be overridable via `kernel.sysctl."kernel.hostname"`]).
