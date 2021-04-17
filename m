From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: extraConfig goes first
Date: Sat, 17 Apr 2021 01:01:48 +0000
Message-ID: <119353.c821740538@nixpkgs.nixlore.dev>
In-Reply-To: <119353@nixpkgs.nixlore.dev>
References: <119353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119353#issuecomment-821740538
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `settings` option could probably be implemented in another PR?

Certainly could be if you're not interested in tackling that now.

I'm not overly familiar with this software so I can't speak to whether the original module author made a mistake or not. So I'll trust your judgement on whether a more flexible approach provides value or not:

https://github.com/NixOS/nixpkgs/commit/60d9045bca16e20be01271f76cee26f343ce2420

With that change you could do something like this:

```
# prepend the contents
virtualisation.libvirtd.extraConfig = lib.mkBefore ''
  auth_unix_ro = "something-else"
  auth_unix_rw = "something-else"
'';

# or replace the file entirely
virtualisation.libvirtd.extraConfig = lib.mkForce ''
  auth_unix_ro = "something-else"
  auth_unix_rw = "something-else"
'';
```

Again, I don't know the software so there might be no value in this... just thought I'd ask :man_shrugging:
