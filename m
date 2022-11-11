From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dendrite: Cleanup options, add global database option
Date: Fri, 11 Nov 2022 12:57:57 +0000
Message-ID: <195376.c1311669201@nixpkgs.nixlore.dev>
In-Reply-To: <195376@nixpkgs.nixlore.dev>
References: <195376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195376#issuecomment-1311669201
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this PR to remove extra options as mentioned above. Maybe there is an argument for keeping the registration options since this is a very basic functionality, but I removed them anyway.

Also added a `settings.global.database.connection_string` option with logic to force the user to pick between the global one or all the other sub-DBs. Some of the sub-DBs are no longer used by dendrite so options for those were also removed.

Also added defaults for `server_name` and `private_key` where a private key gets generated if absent.

Can certainly restructure this PR however is advised.
