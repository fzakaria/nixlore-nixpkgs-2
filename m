From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetServer: 2.009 -> 2.014
Date: Thu, 14 Sep 2023 09:25:32 +0000
Message-ID: <254622.c1719086319@nixpkgs.nixlore.dev>
In-Reply-To: <254622@nixpkgs.nixlore.dev>
References: <254622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254622#issuecomment-1719086319
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aanderse 

Started looking at the problem in https://github.com/NixOS/hydra/issues/1297, this is a part of the solution (but set as a draft since I'll likely do a larger PR). 

Replacing IO::Socket::INET{,6} with IO::Socket::IP seems to be a better approach, as this version of Net::Server supports, but need to look into this in a bit more detail and get som hydra tests up for it.

(We were also looking if it was possible to replace Starman in hydra with some other psgi implementation. Cc @marcusramberg)
