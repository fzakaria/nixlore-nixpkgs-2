From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos: added navidrome service
Date: Tue, 30 Jun 2020 12:26:57 +0000
Message-ID: <91366.c651758964@nixpkgs.nixlore.dev>
In-Reply-To: <91366@nixpkgs.nixlore.dev>
References: <91366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91366#issuecomment-651758964
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this ok for you?

Yes, it's ok. In general it's better to lower the maintenance cost by using upstream-provided configurations but it's not a hard requirement.

> This is hardcoded, maybe an empty default value would be better, so navidrome could choose the default one and this module derivation would not depend on the package version.

Yes, in fact this is one of the reasons for the push of `settings` option. The NixOS options provide good validation against common mistakes and simplify the configuration of the software. However, if there are many many settings, implementing all of the as NixOS options all and keeping them up to date can become a burden, so less common settings are better left to a `settings` option, which only provide validation against syntax and type errors.
