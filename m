From: "levivk" <levivk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Wed, 11 Mar 2026 05:33:20 +0000
Message-ID: <111852.c4036580908@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-4036580908
X-GitHub-Login: levivk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the most common case, you don't even need to disable Docker's iptables integration or add custom config to your iptables - you can simpliy specify the port binding as `"127.0.0.1:8123:8123"` instead of `"8123:8123"`. Then it will only listen on localhost.

Just thought I'd point out that up until last year, docker had a bug that allowed ingress connections despite the localhost binding. https://github.com/moby/moby/issues/45610.
This bug was being exploited even six years ago. https://www.jeffgeerling.com/blog/2020/be-careful-docker-might-be-exposing-ports-world/
