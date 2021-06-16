From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The matomo web-analytics service has a constrained url for archiving requests
Date: Wed, 16 Jun 2021 18:12:03 +0000
Message-ID: <110547.c862601209@nixpkgs.nixlore.dev>
In-Reply-To: <110547@nixpkgs.nixlore.dev>
References: <110547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110547#issuecomment-862601209
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed.
When using nginx, this should probably be:
```nix
ExecStart = "${cfg.package}/bin/matomo-console core:archive --url=https://${cfg.nginx.serverName}";
```
with maybe some logic for http/https.

cc @florianjacob
