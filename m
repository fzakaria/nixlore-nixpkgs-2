From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Thu, 21 Sep 2023 22:10:48 +0000
Message-ID: <255657.c1730364482@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1730364482
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gzip --best` is also quite slow, taking about 6 minutes to repack, vs less than 3 minutes for the stock compression level which still yields something around 950M

[here's my current implementation](https://github.com/NixOS/nixpkgs/commit/b019473fe0299ce2de6b7aafa8424bc0add4c757)

i still think this should be done in a repack option as it seems like i'm not the only one running into this
and i'd be calling the fetcher in my update script as well and prefer not to maintain the rather delicate bash in 2 places

and i feel like this could probably be integrated into the unpacking
(like: pipe the unpacking directly into repacking, maybe even use something like https://github.com/NixOS/nixpkgs/pull/214029 (gitlab has zip archives), as the download may be the biggest time bottleneck (it is here))
but i'd like input from someone more familiar with `fetchFromGitlab` / `fetchZip`
