From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirage: 0.5.2 -> 0.6.4
Date: Wed, 30 Sep 2020 08:56:59 +0000
Message-ID: <99121.c701259133@nixpkgs.nixlore.dev>
In-Reply-To: <99121@nixpkgs.nixlore.dev>
References: <99121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99121#issuecomment-701259133
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problematic part is QML cache. Mirage stores its QML caches in `.cache/mirage/mirage/qmlcache`, however it is not purged on update, causing problems. I suspect it is related to the fact the mirage binary in the Nix store has the creation timestamp 0 (as all files in the store). Can we do anything about it?
