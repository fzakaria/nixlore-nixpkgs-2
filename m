From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 08:53:39 +0000
Message-ID: <125885.c855363997@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#issuecomment-855363997
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the find on stripping.
From what I understood stripping has no effect on beam files. That's why originally `dontStrip` was set to true.
If I understand well, for buildMix it will be useful for dependencies with NIFs so I added `stripDebugList = [ "priv" ];`
with the example of bcrypt that has stuff to be stripped in priv
No problem in removing the `dontStrip` for buildRebar3 in this PR.
