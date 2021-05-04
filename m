From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Tue, 04 May 2021 21:28:35 +0000
Message-ID: <121728.c832260505@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832260505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is one more problem I have: This change doesn't actually help because the `environmentFile` has to be world-readable due to the use of `DynamicUser`. Any idea how to fix that?

To be honest, I feel like reverting ff43bbe53e370fa1072e952b89d0a32fb1dfda3a until we figured this out is a good option. We don't want to ship a module in 21.05 just to make breaking changes shortly after.
