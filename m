From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dstp: 0.3.0 -> 0.4.0
Date: Thu, 09 Dec 2021 09:32:17 +0000
Message-ID: <149707.c989670628@nixpkgs.nixlore.dev>
In-Reply-To: <149707@nixpkgs.nixlore.dev>
References: <149707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149707#issuecomment-989670628
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is a documentation about how to upgrade packages, i'd love to learn it and try my best next time, thanks in advance!

For simple version updates, I update the version number and to get the new hash I run (in the nixpkgs top directory):
```
nix-prefetch-url -A dstp.src
```
For go packages, we also have to update the `vendorSha256` hash, that one is tricky, and what I do is to try to build the package. That will fail, but it gives us the new hash, I don't know a better way.
```
nix-build '<nixpkgs>' -A dstp
# or
nix-shell -p dstp 
```
There is also a bot (https://github.com/r-ryantm) creating PR for those simple version updates. It uses repology to find the latest version: https://repology.org/project/dstp/versions
