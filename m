From: "aequitas" <aequitas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Wed, 11 Jan 2023 20:49:52 +0000
Message-ID: <111852.c1379468082@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-1379468082
X-GitHub-Login: aequitas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled on this with podman which also exhibits this behaviour which is as design and in line with Docker and CNI: https://github.com/containers/podman/issues/15623

The rules for this reside in the NAT iptables table (see https://www.cni.dev/plugins/current/meta/portmap/#dnat) instead of the FILTER table where Docker does its thing.

The best solution seems to use explicit IP's in port mapping `127.0.0.1:8080:8080` or insert rules into the NAT chains.
