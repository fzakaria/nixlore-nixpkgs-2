From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME needs to check revocation for unexpired certificates.
Date: Sat, 10 Jul 2021 11:46:59 +0000
Message-ID: <129838.c877624758@nixpkgs.nixlore.dev>
In-Reply-To: <129838@nixpkgs.nixlore.dev>
References: <129838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129838#issuecomment-877624758
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behavior was introduced in https://github.com/NixOS/nixpkgs/pull/114752 to work around network problems during or perhaps shortly after NixOS activation, causing deployment failures for no good reason.
To resolve this issue, it should _try_ to contact the CA but ignore network-related errors.
Note that we are not supposed to retry, to avoid overloading the CA when it is under load. However, retries will happen as part of base load thanks to the timer unit.

Ideally we improve the activation (switch) logic but this is a hard problem, as pointed out by @arianvp https://github.com/NixOS/nixpkgs/issues/85794#issuecomment-617936402.
