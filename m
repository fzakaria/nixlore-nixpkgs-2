From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Mon, 09 Jan 2023 11:45:10 +0000
Message-ID: <208712.c1375504927@nixpkgs.nixlore.dev>
In-Reply-To: <208712@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#issuecomment-1375504927
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Secrets are passed through the store.
> 
> Yes, that happens when using the `password` option. There is also `passwordFile` which can be used with secret managers like sops-nix, agenix, or krops.

Ah, I see – it’s evaluated at run‐time. I’d suggest to remove the `password` option altogether. I know that a lot of older modules still do this, but I don’t think it makes sense to support something that is inherently insecure.
