From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release: cache all insecure packages except the worse ones
Date: Sat, 20 May 2023 14:45:42 +0000
Message-ID: <233028.c1555927677@nixpkgs.nixlore.dev>
In-Reply-To: <233028@nixpkgs.nixlore.dev>
References: <233028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233028#issuecomment-1555927677
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- My reasoning: if a package is not useful anymore, it should be dropped instead.
- This is easy, also for future cases, and it should be cheap.  (if an expensive one gets discovered, we can e.g. set `hydraPlatforms` in it as well)
- The count looks high, but most of it are `rubyPackages_2_7`.

Downside:
- This way of blacklisting doesn't work transitively, i.e. they can still get pulled by another package to get built on Hydra.  Maybe it doesn't really work now already.
