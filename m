From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: start freshclan after network-online target
Date: Tue, 18 Jan 2022 23:19:43 +0000
Message-ID: <155207.c1015921513@nixpkgs.nixlore.dev>
In-Reply-To: <155207@nixpkgs.nixlore.dev>
References: <155207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155207#issuecomment-1015921513
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that looks reasonable. though we'd suggest to make the freshclam timer persistent to get (roughly) the same update-on-boot behaviour. in that case the `after` in clamd should probably go away as well to not be blocked by an update that's started at the same time as clamd. (also unrelatedly but somewhat connected, the timer should probably have a `RandomizedDelaySec` of at least a few minutes set as well)

caveat though: we don't use clamav, so we can't test any of this.
