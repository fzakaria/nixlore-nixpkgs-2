From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add an option for reloading systemd services after renewal
Date: Sat, 09 Apr 2022 10:52:45 +0000
Message-ID: <140743.c1093896802@nixpkgs.nixlore.dev>
In-Reply-To: <140743@nixpkgs.nixlore.dev>
References: <140743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140743#issuecomment-1093896802
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is very important that any NixOS services switch to using this new `reloadServices` option instead of invoking `systemctl reload` from `postRun`.

This is because the old use patterns can make `auto-upgrade` hang, thus preventing servers from getting automatic security updates as is happening with `simple-nixos-mailserver`:

https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/merge_requests/265?commit_id=fcabcaba5f7f41aacb5b6ae366d5fd187c7e59a3#note_906912320

It would be great if anybody could check whether the "`systemctl reload` in `postRun`" is used anywhere in nixpkgs.
