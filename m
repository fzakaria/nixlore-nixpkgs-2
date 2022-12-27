From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Tue, 27 Dec 2022 14:38:22 +0000
Message-ID: <201907.c1365947873@nixpkgs.nixlore.dev>
In-Reply-To: <201907@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#issuecomment-1365947873
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should do it:
```nix
configFormat = pkgs.formats.ini {
  mkKeyValue = lib.generators.mkKeyValueDefault {} " = ";
};
```
