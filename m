From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 11 Jul 2023 16:26:52 +0000
Message-ID: <177272.c1631130311@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1631130311
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd really like to try and remove `tryEval` in order to get the "original" error messages, however this would break the undocumented `handleEvalIssue` configuration option, since this would imply directly `throw`ing in check-meta. I could conditionally use `tryEval` based on `handleEvalIssue` being set, but then there would be different (and probably a lot worse) error messages in the latter case.

There is no `tryEval` variant which happens to catch any `throw` messages?
