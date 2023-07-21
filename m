From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: install shell completions and drop `openssl`
Date: Fri, 21 Jul 2023 08:36:30 +0000
Message-ID: <244607.c1645219198@nixpkgs.nixlore.dev>
In-Reply-To: <244607@nixpkgs.nixlore.dev>
References: <244607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244607#issuecomment-1645219198
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @greizgh @fd, I think that we could drop `openssl` while building `sqlx-cli`.
`sqlx-cli` supports `rustls` and `rustls >=0.21.0` can now be used to set up TLS connections addressed by IP rather than a domain name.
We could use the feature `--features rustls,postgres,sqlite,mysql,completions` to build the `sqlx-cli`.
Here is the git commit that I tested on my local machine: https://github.com/xrelkd/nixpkgs/commit/a0465cdf054a9476898a87301350ee467955ed09.
