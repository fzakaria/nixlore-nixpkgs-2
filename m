From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Sapling
Date: Fri, 18 Nov 2022 19:38:34 +0000
Message-ID: <201473.c1320450157@nixpkgs.nixlore.dev>
In-Reply-To: <201473@nixpkgs.nixlore.dev>
References: <201473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201473#issuecomment-1320450157
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a PR: https://github.com/NixOS/nixpkgs/pull/201798

It uses autoPatchelfHook to get the Ubuntu 22.04 deb working on NixOS. Ideally, `exec/hgmain` would be built via Cargo. I tried a frankenbuild of that, building `hgmain` and then copying the `site-packages` from the deb into a directory and setting `PYTHONPATH` to said dir, which worked. There's a shared object in the site packages that I don't know how is built yet.
