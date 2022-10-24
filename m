From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.4.2 -> 15.5.0
Date: Mon, 24 Oct 2022 02:57:50 +0000
Message-ID: <197470.c1288346039@nixpkgs.nixlore.dev>
In-Reply-To: <197470@nixpkgs.nixlore.dev>
References: <197470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197470#issuecomment-1288346039
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be two main issues after skimming the logs:

1. Gitaly now requires libgit2 v1.5.0, and we currently pin it to v1.3.0. Easy fix.
2. `Could not find omniauth-google-oauth2-1.1.1 in locally installed gems`: looks like the vendored gems list was changed more than I thought, I'll fix it.

Hopefully everything's green after these fixes, and we just have to deal with the Gemfile modification stuff I mentioned initially.
