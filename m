From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {montserrat,b612}: fix build
Date: Mon, 14 Nov 2022 21:50:26 +0000
Message-ID: <200953.c1314454320@nixpkgs.nixlore.dev>
In-Reply-To: <200953@nixpkgs.nixlore.dev>
References: <200953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200953#issuecomment-1314454320
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can apply a filter on `fetchFromGitHub`?

We could do `sparseCheckout`, but that would force `fetchFromGitHub` to use `fetchgit` rather than `fetchzip`. The latter is usually simpler and probably involves less network traffic, and the former does involve a bunch of extra steps, too (like deleting the `.git` directory, which `fetchgit` does by default).
