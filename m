From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix ACL permissions
Date: Thu, 09 Nov 2023 15:29:33 +0000
Message-ID: <259937.c1804050269@nixpkgs.nixlore.dev>
In-Reply-To: <259937@nixpkgs.nixlore.dev>
References: <259937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259937#issuecomment-1804050269
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks like it's going to work just fine, but honestly we're not fond of putting things into `/etc` that needn't be there. the passwd files are generated as part of pre-start processing, it'd probably be better to copy the acl files from the store into the same location and chmod them there. (we're still not convinced mosquitto requiring 0400 for the *acl* files is reasonable, either)

@ofborg test mosquitto
