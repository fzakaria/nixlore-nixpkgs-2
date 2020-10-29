From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Thu, 29 Oct 2020 23:02:35 +0000
Message-ID: <97372.c719072010@nixpkgs.nixlore.dev>
In-Reply-To: <97372@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#issuecomment-719072010
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently with promscale 0.1.1 (#102013) the test breaks, because of postgres version mismatch.
Now it needs postgresql 12, tested with following in my local branch:

```
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix

-  postgresql = postgresql_11.override { this = postgresql; };
+  postgresql = postgresql_12.override { this = postgresql; };
   postgresqlPackages = recurseIntoAttrs postgresql.pkgs;
   postgresql11Packages = pkgs.postgresqlPackages;
+  postgresql12Packages = pkgs.postgresqlPackages;
```
