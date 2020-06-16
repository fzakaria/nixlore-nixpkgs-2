From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cryptpad: allow config with attrset
Date: Tue, 16 Jun 2020 20:06:25 +0000
Message-ID: <89384.c644984729@nixpkgs.nixlore.dev>
In-Reply-To: <89384@nixpkgs.nixlore.dev>
References: <89384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89384#issuecomment-644984729
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reviewing this I got bit by the fact that
```
services.cryptpad = {
enable = true;
settings = { /* foo */ };
}
```
ignores the specified settings.

I wonder if we should do the following:
* make the default value of `configFile` null (the example config file can be an `example`)
* add an assertion that exactly one of `configFile` and `settings` is set to a non default value.


Otherwise I tested it and it works.
