From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix doesn't use .npmrc settings
Date: Mon, 27 Sep 2021 21:12:05 +0000
Message-ID: <139227.c928284882@nixpkgs.nixlore.dev>
In-Reply-To: <139227@nixpkgs.nixlore.dev>
References: <139227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139227#issuecomment-928284882
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the elaboration! I'll try generating a `yarn.nix` file and adding the auth token there. It's definitely not ideal, but it sounds like it'll work. In terms of handling this in future versions of yarn2nix, I would be fine with passing in a path to a file with my token or even using something like [agenix](https://github.com/ryantm/agenix) if necessary. The big thing is leaking a secret into the nix store. If I have a private repo, I might be able to commit my secret to git through `yarn.nix` or otherwise, but it'll put the secret in the store, which I don't want because then it might stick around on CI servers, cachix, or my local machine.
