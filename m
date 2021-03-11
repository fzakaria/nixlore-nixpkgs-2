From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nixos/acme regression: chown: Operation not permitted
Date: Thu, 11 Mar 2021 21:08:32 +0000
Message-ID: <115976.c797050030@nixpkgs.nixlore.dev>
In-Reply-To: <115976@nixpkgs.nixlore.dev>
References: <115976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115976#issuecomment-797050030
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In a way it's weird that the code tries to do `chown` as non-root user, because it'll always fail if the ownership is not already correct. But maybe the point is just to _verify_ the ownership?

Verifying the owner is correct, but setting the group is the main intention since it can be changed between rebuilds (and will work in normal circumstances). I guess `chgrp` would be clearer here now that I think about it, and would still raise and appropriate error if the owner is not acme. I'll add it to the list 👍 Thanks!
