From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname --fqdn broken when enableIPv6 = false
Date: Wed, 26 Oct 2022 19:52:33 +0000
Message-ID: <196934.c1292580339@nixpkgs.nixlore.dev>
In-Reply-To: <196934@nixpkgs.nixlore.dev>
References: <196934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196934#issuecomment-1292580339
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also seem to have hit this, but do not run `networking.enableIPv6 = false`, but a customized `networking.extraHosts`. I have however not tested removing `extraHosts`, as my servers rely on the configuration section to run.

Have a feeling it may be a fragile section when changes in `networking.` happens. Also stopping `nscd` solves it as well. Running nixos unstable.
