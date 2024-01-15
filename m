From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 16:07:24 +0000
Message-ID: <133542.c1892443843@nixpkgs.nixlore.dev>
In-Reply-To: <133542@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#issuecomment-1892443843
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These new changes have been done:

 - `programs.gnupg.agent.pinentryFlavor` was removed in favor of `pinentryPackage`. This way other compatible pinentries can be used. I would like to do the same change in the home-manager module. /cc @ambroisie 
 - The old multiple outputs interface is kept around as an alias.
 - Compared to the previous version of this PR, `pkgs.pinentryFlavors` was removed since there is not merit in carrying this as an attrset around much longer. All packages are called `pinentry-*` and only accessible via these top-level attributes.
 - Proper override-ability is ensured.
