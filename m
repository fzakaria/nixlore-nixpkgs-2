From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Mon, 05 Sep 2022 23:06:07 +0000
Message-ID: <183072.c1237515244@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1237515244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not implement the loud warning when name collisions are introduced as was discussed in the previous PR, right?

It **does** implement the loud warning.  Actually it is more than a warning: it will `throw`, which will cause OfBorg to fail CI on any PR which attempts to introduce a collision:

https://github.com/NixOS/nixpkgs/pull/183072/files#diff-9d1ef0419a63492a93e8223ffbe653714958b8f791e68b72d4dbf8a26f67551aR209

Edit: apparently github doesn't provide any way to link to a specific line in an unmerged PR?  Anyways search the "files changed" for `unionOfDisjoint`.

> Is there a way to test whether this fixes Hydra's bootstrap-tools job on a local machine (without Hydra)?

I added instructions explaining how to do that in https://github.com/NixOS/nixpkgs/pull/181157
