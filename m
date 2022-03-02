From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/elasticsearch: fix postStart to allow non-localhost listenAddress
Date: Wed, 02 Mar 2022 08:05:26 +0000
Message-ID: <152766.c1056516642@nixpkgs.nixlore.dev>
In-Reply-To: <152766@nixpkgs.nixlore.dev>
References: <152766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152766#issuecomment-1056516642
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled over a variant of this problem. Elasticsearch allows specifying [special values](https://www.elastic.co/guide/en/elasticsearch/reference/7.17/modules-network.html#network-interface-values), like `_local_`, `_site_`, `_global_`, and `_[networkInterface]_`, which will also cause the service to appear to hang. Notably these values don't exclude ipv6 by default, so `_local_` isn't equivalent to `127.0.0.1`. Perhaps in these cases we just have to disable the check?
