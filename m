From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve security about acme certs
Date: Mon, 22 Aug 2022 12:14:16 +0000
Message-ID: <179155.c1222272599@nixpkgs.nixlore.dev>
In-Reply-To: <179155@nixpkgs.nixlore.dev>
References: <179155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179155#issuecomment-1222272599
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this fixes #162924. 🎉
> 
> @m1cr0man Per your comments in that issue, do you think this is still a good solution? Specifically wrt your concerns about attacks from the ACME end of things.

Yeah I'm happy with this solution. By assigning a default group that matches the caddy service we cover naive configurations where the cert is only being used for caddy and no group has been explicitly assigned. In cases where the group is explicitly assigned I think the docs and usage are quite clear that you would need to amend caddy's extraGroups to grant access. This is in line with how other web servers work.
