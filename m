From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.6.0 -> 15.6.1
Date: Thu, 01 Dec 2022 04:49:57 +0000
Message-ID: <203868.c1333167150@nixpkgs.nixlore.dev>
In-Reply-To: <203868@nixpkgs.nixlore.dev>
References: <203868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203868#issuecomment-1333167150
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to be possibly be related to a new Gem dependency regarding `devise-two-factor`:
```shell
[root@nixos:~/nixpkgs/pkgs/applications/version-management/gitlab]# ./update.py update-rubyenv
Downloading /root/.cache/bundix/https_rubygems_org_gems_attr_encrypted-3_2_4_gem from https://rubygems.org/gems/attr_encrypted-3.2.4.gem
/nix/store/byfwpx0vdqrbazqdijzdjyyx0p8wwv61-bundix-2.5.1/lib/ruby/gems/2.7.0/gems/bundix-2.5.0/lib/bundix/source.rb:23: warning: calling URI.open via Kernel#open is deprecated, call URI.open directly or use URI#open
Authentication is required for rubygems.org.
Please supply credentials for this source. You can do this by running:
 bundle config packages.shopify.io username:password
Skipping attr_encrypted: couldn't fetch hash for attr_encrypted-3.2.4
```
