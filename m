From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 13:45:21 +0000
Message-ID: <108262.c753619347@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753619347
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the command didn't output anything, so I suppose that passed the integrity check?

I'm not sure sure, sometimes the `nix-*` cli tools can be kinda unintuitive :D You may want to check if you got `0` as exit-code, but if that's the case, we can safely assume that the store-path is fine.

A few more ideas regarding the `nix-shell` case:

* Try running `nix-shell` with `--pure` and see if it's still reproducible. If not, we can assume that something on your system (and not the package itself) is the problem.
* Maybe try running `php` with `env USE_ZEND_ALLOC=0 php -v`. Not sure if that makes any difference in your case, but it's worth a try.

Another idea: is this target server a QEMU VM (or sth. similar)? If that's the case and there isn't anything sensitive, you could export it as `qcow2` image and then somebody (maybe me :)) could look at this.
