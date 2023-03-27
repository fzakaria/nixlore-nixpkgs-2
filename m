From: "vaci" <vaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aeron: 1.40.0 -> 1.42.1
Date: Mon, 27 Mar 2023 09:01:24 +0000
Message-ID: <222508.c1484768400@nixpkgs.nixlore.dev>
In-Reply-To: <222508@nixpkgs.nixlore.dev>
References: <222508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222508#issuecomment-1484768400
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you motivate this change? building from source seems more desirable.

Aeron is built with gradle, which is a poor fit for sandboxed or reproducible builds in general as it can pull random dependencies during the build phase. Hence the hack in the existing derivation to build everything twice (the first time, in order to force the dependencies to be fetched). 

For now, at least, this patch ensures that we have a clean and reliable installation by pulling an "official" binary from a pre-existing repository (Maven Central), and it's similar approach to a number of existing java packages.
