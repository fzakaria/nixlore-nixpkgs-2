From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Thu, 08 Feb 2024 14:42:08 +0000
Message-ID: <245155.c1934265618@nixpkgs.nixlore.dev>
In-Reply-To: <245155@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#issuecomment-1934265618
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @e1mo for the review 👍 Added the requested changes!

@Ma27 I tried this

```
assertions = [
  {
    assertion = cfg.settings.dbtype == "sqlite" -> cfg.settings.dbuser == null;
    message = ''When using sqlite as dbtype, dbuser and dbpass should not be set'';
  }
];
```

But this assertion is also true for default vaue dbuser == "nextcloud". Don't know how to handle this correctly
