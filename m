From: "dmoonfire" <dmoonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Mon, 07 Aug 2023 11:01:04 +0000
Message-ID: <246461.c1667645415@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1667645415
X-GitHub-Login: dmoonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's close to my problem. Deleting the AdGuardHome.yaml effectively fixed it for me. I suspect the reason is that the schena is rolled forward to 24 before the closure is installed (the one in /nix/store) but when it is mwrged with the one in /var/lib, it merged the 24 into that file so the service doesn't roll the old data (what was in /var/lib before update) up to the new schema and blows up.
