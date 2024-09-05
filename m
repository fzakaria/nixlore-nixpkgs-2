From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pixelfed nixos module can't serve images
Date: Thu, 05 Sep 2024 16:00:05 +0000
Message-ID: <235147.c2332111514@nixpkgs.nixlore.dev>
In-Reply-To: <235147@nixpkgs.nixlore.dev>
References: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-2332111514
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems from [these installation docs](https://pixelfed.github.io/docs-next/running-pixelfed/installation.html) that pixelfed assumes it is running under the same user as nginx.
> ```
> ...
> [Service]
> User=http
> ...
> ```
And 
> The example above assumes... that your distribution uses the http user to serve Nginx.

This seems like a Bad Choice, but it does mean that giving group read permissions to those files is not going to be any worse than a typical pixelfed installation (and in fact, is better because pixelfed still cannot read everything nginx can)
