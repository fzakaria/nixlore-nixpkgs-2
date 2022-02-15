From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.HashStoredIterator: init at 0.008
Date: Tue, 15 Feb 2022 13:28:47 +0000
Message-ID: <160048.r882982809@nixpkgs.nixlore.dev>
In-Reply-To: <160048@nixpkgs.nixlore.dev>
References: <160048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160048#pullrequestreview-882982809
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build via ofborg to fails on Darwin
https://logs.nix.ci/?key=nixos/nixpkgs.160048&attempt_id=95965385-a27b-4e58-810d-a0ce69e7318c

Try adding:

```
perlPreHook = lib.optionalString stdenv.isDarwin "export LD=$CC";
```
