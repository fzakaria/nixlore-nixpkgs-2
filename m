From: "snawaz" <snawaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Mon, 16 Mar 2020 17:36:04 +0000
Message-ID: <191128.c1246030417@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-1246030417
X-GitHub-Login: snawaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-hash` is what you probably need: https://www.mankier.com/1/nix-hash

Use this command to compute the sha256 to be used with `fetchurl` or such: 

```bash
$ nix-hash --flat --base32 --type sha256 your-file.zip
```
