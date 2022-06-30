From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: disable line-clearing with TERM=dumb
Date: Thu, 30 Jun 2022 13:54:32 +0000
Message-ID: <179027.c1171250148@nixpkgs.nixlore.dev>
In-Reply-To: <179027@nixpkgs.nixlore.dev>
References: <179027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179027#issuecomment-1171250148
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build largely passes TERM from the invoking shell to the builder, so patching ninja wouldn't help very much. setting TERM=dumb by default would also affect all other builds and all other commands. that might arguably be a good thing for reproducibility, but it'll mess with builders that can output pretty *and* useful logs right now :(
