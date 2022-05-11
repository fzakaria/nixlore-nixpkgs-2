From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Enable crash reporter by default.
Date: Wed, 11 May 2022 12:51:19 +0000
Message-ID: <171900.c1123720597@nixpkgs.nixlore.dev>
In-Reply-To: <171900@nixpkgs.nixlore.dev>
References: <171900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171900#issuecomment-1123720597
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without the debug symbols that match your build the crash reports will not contain actionable information.

https://firefox-source-docs.mozilla.org/crash-reporting/uploading_symbol.html

No debug symbols, no dice. Exposing the debug symbols via a separate output should be feasible though. But expecting users to manually upload them is unrealistic, given that they need to create an account, that needs to be manually given permissions.

> Symbols are uploaded via your account on symbols.mozilla.org. Visit https://symbols.mozilla.org/ and log in. Then request upload permission by filing a bug in the Socorro component using this template. If you don’t have an account yet use the template to request one.

Post-build hooks on hydra anyone?
