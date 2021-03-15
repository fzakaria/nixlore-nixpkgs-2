From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nixos/acme regression: chown: Operation not permitted
Date: Mon, 15 Mar 2021 01:40:43 +0000
Message-ID: <115976.c799033448@nixpkgs.nixlore.dev>
In-Reply-To: <115976@nixpkgs.nixlore.dev>
References: <115976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115976#issuecomment-799033448
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing and some [source code reading](https://github.com/go-acme/lego/blob/37746be75f31b4d6799d96e15734eb1480808130/providers/http/webroot/webroot.go#L35), I found that I don't actually need to fix .well-known any more. I'm almost certain this wasn't the case at one point, but alas removing it will resolve issues here.

I have stripped the problematic part of the renewal script down to its bare minimum - it now only runs the following commands:
```bash
mkdir -p '${data.webroot}/.well-known/acme-challenge' && chgrp '${data.group}' ${data.webroot}/.well-known/acme-challenge
```
The chgrp is required as the configured group can be changed between runs. Arguably this could be removed too if you assume that acme will always own this folder, and the changes I've made [to solve #114751](https://github.com/NixOS/nixpkgs/issues/114751#issuecomment-799017870). (Set UMask to 0022 for the service) make it world readable. In an abundance of caution, I am going to keep it around for now.
