From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 26 Oct 2022 09:41:42 +0000
Message-ID: <189539.c1291771897@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1291771897
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cache format has been stable for 5 years, which makes me confident in using it as an output for a FOD.

Still, putting complex logic inside an FOD always comes with some risk. If at any time, there appears to be a bug in your fetcher, you might not be able to fix it without breaking peoples hashes. Also, adding features later might be hard, because those must never change the output for existing users.

It would be good if critical inputs, like the rust code of the fetcher, would trigger a re-build of the FOD once changed.
I think that can be achieved, by hashing the store path names of these inputs via `builtins.hashString` and putting that hash into the `name` of the FOD.
