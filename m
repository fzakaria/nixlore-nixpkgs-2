From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme.certs fails to renew certs if email has changed.
Date: Fri, 09 Sep 2022 12:48:05 +0000
Message-ID: <190493.c1241935537@nixpkgs.nixlore.dev>
In-Reply-To: <190493@nixpkgs.nixlore.dev>
References: <190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190493#issuecomment-1241935537
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem may be here:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.nix#L379

We are checking that we have an account, but not checking that it actually matches `accountHash`.
