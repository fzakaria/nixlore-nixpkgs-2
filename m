From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snitun: disable failing test on darwin
Date: Sat, 10 Apr 2021 11:22:05 +0000
Message-ID: <119009.c817120538@nixpkgs.nixlore.dev>
In-Reply-To: <119009@nixpkgs.nixlore.dev>
References: <119009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119009#issuecomment-817120538
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, tests appear to be trouble in general. For example, nixpkgs-review does concurrent builds on Python 3.8 and 3.9 locally, but it's trying to listen on a specific port and bind fails with a conflict. Even with sandboxing, there's no network namespacing, unlike Linux. I don't know how Hydra works, but maybe it schedules builds differently and won't have this issue?

I did separate builds for `python38Packages.snitun` and `python39Packages.snitun`, as well as for `hass-nabucasa` (which nixpkgs-review marked for rebuild) and those builds went fine, but they also work on `master`. So maybe it was just the port conflict all along? 😕

Now that I have cache locally for those, `nixpkgs-review pr 118965` (the certbot PR) also succeeds.
