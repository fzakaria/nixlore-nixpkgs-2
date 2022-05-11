From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Wed, 11 May 2022 19:44:09 +0000
Message-ID: <140890.r969907157@nixpkgs.nixlore.dev>
In-Reply-To: <140890@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#pullrequestreview-969907157
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on a intermittently-connected laptop and works.

The script that refreshes the endpoints quits with error when it's not possible to resolve the name of the peer and so the unit dies. This will happen 100% on a laptop with no automatic connection at boot.

The PR *does not* change the script and just guarantees that the refresh operation is tried every `dynamicEndpointRefreshSeconds` even when the script fails so it's a safe merge unless I'm missing a usecase where having the peers *not* refreshed is somehow expected.

Somewhat related to #165474 i.e. lifecycle of wireguard-related units.

Also thanks @seb314

Reviewed-by: zarelit <zarelit@users.noreply.github.com>
