From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nixos/acme regression: chown: Operation not permitted
Date: Sun, 14 Mar 2021 15:35:59 +0000
Message-ID: <115976.c798928078@nixpkgs.nixlore.dev>
In-Reply-To: <115976@nixpkgs.nixlore.dev>
References: <115976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115976#issuecomment-798928078
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason .well-known is also chown'ed is that lego (the ACME client that the module uses) tries to create acme-challenge every time, and will throw a permissions error before checking if it exists. I thought I had a copy of the error in #106857 comments somewhere but I can't find it now, so I will test it once again to make sure.

As for a more permanent fix, I think I will move these ownership fixes into the acme-fixperms.service which runs as root.
