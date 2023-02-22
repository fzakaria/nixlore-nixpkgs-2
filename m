From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-coredump: fix group id
Date: Wed, 22 Feb 2023 13:19:59 +0000
Message-ID: <215345.c1440005943@nixpkgs.nixlore.dev>
In-Reply-To: <215345@nixpkgs.nixlore.dev>
References: <215345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215345#issuecomment-1440005943
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~And I just checked `systemctl cat systemd-coredump@.service`, the user/group looks unused, and there are no files owned by it across my fleet of machine.~
Edit: oh this is handled not by the unit but by systemd-coredump itself: https://github.com/systemd/systemd/blob/81cfea95e51c72da6765b517e7038b3e7e3dec9f/src/coredump/coredump.c#L909
