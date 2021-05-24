From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scrapy: disable flaky test
Date: Mon, 24 May 2021 04:46:54 +0000
Message-ID: <124153.c846729539@nixpkgs.nixlore.dev>
In-Reply-To: <124153@nixpkgs.nixlore.dev>
References: <124153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124153#issuecomment-846729539
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it's related to the libxml2 bump, which is known to have caused several regressions
```
d01a4e3fe99cdc9f4015e741edfd3c77a5d90a37 is the first bad commit
commit d01a4e3fe99cdc9f4015e741edfd3c77a5d90a37
Author: Jan Tojnar <jtojnar@gmail.com>
Date:   Thu May 13 18:11:20 2021 +0200

    libxml2: 2.9.10 → 2.9.12

    https://mail.gnome.org/archives/xml/2021-May/msg00000.html

    CVE-2021-3541

 pkgs/development/libraries/libxml2/default.nix | 28 +++-----------------------
 1 file changed, 3 insertions(+), 25 deletions(-)
bisect run success
```
