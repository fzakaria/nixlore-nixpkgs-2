From: "chpill" <chpill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metabase: Problem reading font data (can't send emails from dashboard)
Date: Thu, 25 Jan 2024 13:00:03 +0000
Message-ID: <215562.c1910173978@nixpkgs.nixlore.dev>
In-Reply-To: <215562@nixpkgs.nixlore.dev>
References: <215562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215562#issuecomment-1910173978
X-GitHub-Login: chpill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mamcx you are not overriding the metabase package used by the service, only the one made available in your `systemPackages`. Sadly, the metabase service does not provide an option to change the jdk package it uses, so you will have to resort to an overlay, as the additionnal context by @bbigras explains. I just tested with a very slightly different overlay:

```nix
(self: super: { metabase = super.metabase.override { jdk11 = super.jdk17; };})
```

I can see metabase starting with the jdk 17 when I `journalctl -f -u metabase.service`.
