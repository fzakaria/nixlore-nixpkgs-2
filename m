From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: pin flask-babel to fix build failure
Date: Fri, 03 Feb 2023 10:44:52 +0000
Message-ID: <214311.c1415677775@nixpkgs.nixlore.dev>
In-Reply-To: <214311@nixpkgs.nixlore.dev>
References: <214311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214311#issuecomment-1415677775
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, yeah. 
That is a known issue.
From the top of the test file:
```
  Due the the needed parameters a direct call to "nixosTests.pgadmin4" fails
  and needs to be called as "pgadmin4.tests"
```
https://github.com/NixOS/nixpkgs/blob/f782da699e47a092764f64fc10324779f603f03b/nixos/tests/pgadmin4.nix#L4-L16
