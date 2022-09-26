From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: reintroduce limiting by system load
Date: Mon, 26 Sep 2022 22:16:07 +0000
Message-ID: <192799.c1258700225@nixpkgs.nixlore.dev>
In-Reply-To: <192799@nixpkgs.nixlore.dev>
References: <192799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192799#issuecomment-1258700225
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People who have RAM issues still have the option of reducing `cores`, and I'd argue that that's more appropriate. Load doesn't rise immediately, so it's likely that there's a burst with lots of processes at the beginning of a build (observed on hydra before the removal of the load limit). This can easily exhaust RAM too.
