From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: use upstream unit defaults
Date: Thu, 19 May 2022 20:34:24 +0000
Message-ID: <173668.c1132179582@nixpkgs.nixlore.dev>
In-Reply-To: <173668@nixpkgs.nixlore.dev>
References: <173668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173668#issuecomment-1132179582
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to also use network-online.target. The reasoning being, that it allows binding to specific addresses, which would be racy when starting after `network.target`, which only guarantees devices exist.

Tests still hold.
