From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify nixos version suffixes across flake and non-flake builds to demonstrate flakes
Date: Mon, 26 Oct 2020 12:32:29 +0000
Message-ID: <101622.c716516561@nixpkgs.nixlore.dev>
In-Reply-To: <101622@nixpkgs.nixlore.dev>
References: <101622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101622#issuecomment-716516561
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved this with a small extra module to override the extra version info provided by the flake input:

```
({config,lib,...}: with lib; { system.nixos.revision = mkForce null; system.nixos.versionSuffix = mkForce "pre-git"; })
```
