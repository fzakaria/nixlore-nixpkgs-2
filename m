From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use `uniq` in the type of system.build
Date: Thu, 20 Jan 2022 22:30:18 +0000
Message-ID: <155963.c1017983986@nixpkgs.nixlore.dev>
In-Reply-To: <155963@nixpkgs.nixlore.dev>
References: <155963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155963#issuecomment-1017983986
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before `attrsOf unspecified`, it was `attrs`, which would replace attributes arbitrarily in case of duplicates; arbitrary being determined by the module import order and module system internals. So `uniq` will only find pre-existing problems.
