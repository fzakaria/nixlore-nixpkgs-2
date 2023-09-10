From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBunModules: init
Date: Sun, 10 Sep 2023 16:26:20 +0000
Message-ID: <221981.c1712859314@nixpkgs.nixlore.dev>
In-Reply-To: <221981@nixpkgs.nixlore.dev>
References: <221981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221981#issuecomment-1712859314
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lockb file is a binary file, so I see the chances of parsing it as relatively low.

@winterqt you are saying that the contents of the node_modules directory are not deterministic, so we can't rely on it, the vendorHash would potentially change. Did I understand right ?
The first version of buildNpmDeps was relying on `npm ci` right ? (maybe I remember wrong). If bun produces a deterministic node_modules directory, then we should be fine using vendorHash mechanism ? I could be missing something here, just trying to figure out a way around parsing the lockfile.
