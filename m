From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sun, 19 Mar 2023 13:26:10 +0000
Message-ID: <221321.c1475255691@nixpkgs.nixlore.dev>
In-Reply-To: <221321@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1475255691
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the new config format is good. `keyConfig` should be generated with a `runCommand` that `cat`s the two fragments together, and the result of that assigned to `source` of the etc file instead of `text`. doing as you have is [IFD](https://nixos.wiki/wiki/Import_From_Derivation) and isn't allowed on all machines.

systemd *system* services can be run as arbitrary users/groups by setting `User/Group/DynamicUser`. this is different from systemd *user* services which run in the context of a user service manager and can only run as that user (to first approximation). `keyd` should continue to run as a system service, but not with uid/gid 0 if that's at all possible. (that kanata can do it is a sign in favor of this)
