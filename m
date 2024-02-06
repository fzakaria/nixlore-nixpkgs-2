From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rss-bridge: add config option
Date: Tue, 06 Feb 2024 23:04:14 +0000
Message-ID: <223148.c1930916653@nixpkgs.nixlore.dev>
In-Reply-To: <223148@nixpkgs.nixlore.dev>
References: <223148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223148#issuecomment-1930916653
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After [communicating](https://github.com/RSS-Bridge/rss-bridge/pull/3842#issuecomment-1859212409) with @dvikan about this, I completely re-wrote this PR to support existing upstream methods. Now we use environment variables, injected through the nginx config. I've now tested this change quite thoroughly and it works nicely so far. The whitelist option is properly removed and aliased, the cache directory continues to be set at `${dataDir}/cache` by default.
(If one were to use a literal `"` in a config name or value that would break the nginx config, so it would be catched by that check as well, anything else should be properly escaped and formatted).


After some time we might consider dropping the pkg patches altogether (that'd break for people that manually created a config.ini.php file).

Maybe @SuperSandro2000 you'd like to look at this as well?
