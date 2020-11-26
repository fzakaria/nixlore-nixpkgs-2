From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRubyGem: fix to support bundler install --redownload
Date: Thu, 26 Nov 2020 06:27:33 +0000
Message-ID: <104977.c734101676@nixpkgs.nixlore.dev>
In-Reply-To: <104977@nixpkgs.nixlore.dev>
References: <104977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104977#issuecomment-734101676
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaghavSood thanks for the feedback; changed the target branch to _staging_

Others looking at the PR may wonder the motivation:
At my employer I use a mix of installing some gems via Nix through _buildEnv_ however we still rely on bundler for many gems.
(incremental transition)

Gems which exist in the _Gemfile_ (direct or transitive) that bundler wants to install that were also installed via Nix succumb to the error described in the description above.
