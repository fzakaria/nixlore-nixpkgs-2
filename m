From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: josm: Scripting plugin clipboard fails with `IllegalAccessException`
Date: Wed, 20 Apr 2022 17:14:58 +0000
Message-ID: <169233.c1104203012@nixpkgs.nixlore.dev>
In-Reply-To: <169233@nixpkgs.nixlore.dev>
References: <169233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169233#issuecomment-1104203012
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the reason it works in Debian is they’re using an older version of Java that defaulted to lax permissions; I can reproduce its behavior with:

```nix
josm.override { jre = jdk11; }
```

Reporting at Gubaer/josm-scripting-plugin#95 instead, thanks.
