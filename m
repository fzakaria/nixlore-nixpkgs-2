From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/environment: fix variables type
Date: Wed, 28 Dec 2022 23:11:23 +0000
Message-ID: <208045.c1366974832@nixpkgs.nixlore.dev>
In-Reply-To: <208045@nixpkgs.nixlore.dev>
References: <208045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208045#issuecomment-1366974832
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt `path` used to accept lists, and `either`/`oneOf` eagerly used the first type that matches.

I've opened #208168 to change this. That PR allows this PR to be reverted, but I didn't revert it, in case #208168 might be reverted.

Confirmed that it is a proper fix in itself by testing that
- `nixosTests.gnome` instantiation reproduced the error after reverting this,
- it does not reproduce the error after #208168 _and_ reverting this.
