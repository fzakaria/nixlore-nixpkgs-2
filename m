From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btcpayserver: 1.0.7.2 -> 1.1.1
Date: Wed, 05 May 2021 12:09:43 +0000
Message-ID: <121680.c832636764@nixpkgs.nixlore.dev>
In-Reply-To: <121680@nixpkgs.nixlore.dev>
References: <121680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121680#issuecomment-832636764
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Improve gpg verification](https://github.com/erikarvstedt/nixpkgs/commits/btcpayserver-1.1.0-ea-2):
- Fix that the git repo created in `update-common.sh` is never deleted because `trap` is overriden in `create-deps.sh`
- Remove unneeded tar roundtrip
- Only fetch the required release instead of the whole repo
- Add `refetch=1 ./update.sh` mode for reviewers, which re-verifies the content hash via GPG and recreates the deps file
- Use the new SRI hash format (`sha256-8aBv...`)
