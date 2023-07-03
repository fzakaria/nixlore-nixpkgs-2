From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Mon, 03 Jul 2023 14:50:08 +0000
Message-ID: <240982.c1618517289@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1618517289
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Multiple instances in different network namespaces do work, but it would required to execute the jool file commands in ip netns exec, which neither this or the other PR does.

The network namespace can be specified per-instance with `systemd.service.jool-nat64-${name}.serviceConfig.NetworkNamespacePath` or `JoinsNamespaceOf`.

Edit: I mean by the user, I don't suggest adding aliases for these options.
