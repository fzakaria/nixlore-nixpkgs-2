From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ups: add options for essential config files
Date: Sat, 09 Dec 2023 18:48:55 +0000
Message-ID: <213006.c1848612520@nixpkgs.nixlore.dev>
In-Reply-To: <213006@nixpkgs.nixlore.dev>
References: <213006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213006#issuecomment-1848612520
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amaxine Thanks for the merge. Regarding breaking changes: When `upsmon` is enabled, the default configuration for the new options will fail the `MINSUPPLIES` assertion, so users will see that something has changed at evaluation time. That assertion is only disabled if `mode == "none"`. It's maybe not the best warning mechanism, but it should protect existing users.
