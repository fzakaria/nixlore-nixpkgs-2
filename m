From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add to invidious service a system user and group
Date: Thu, 17 Aug 2023 04:22:05 +0000
Message-ID: <249611.r1581754148@nixpkgs.nixlore.dev>
In-Reply-To: <249611@nixpkgs.nixlore.dev>
References: <249611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249611#pullrequestreview-1581754148
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As @Majiir said, using a dynamic user is preferred.

To use agenix for `services.invidious.hmacKeyFile`, you can use the `LoadCredential` feature (`man systemd.exec`) of systemd.  You can find examples in Nixpkgs.  With that, you do not need to change hmac secret's user and group.
