From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: Add `dynamicEndpointRefreshSeconds` option
Date: Sun, 09 May 2021 04:48:24 +0000
Message-ID: <121331.c835679326@nixpkgs.nixlore.dev>
In-Reply-To: <121331@nixpkgs.nixlore.dev>
References: <121331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121331#issuecomment-835679326
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The feature is great, but turning the regular oneshot service into `simple` + sleep gives me a slightly bad taste in the mouth. How about this instead - leave the exiting units alone and then have a simple timer + oneshot that runs the `wg set wg0 peer` bit?
