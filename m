From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: add darwin support
Date: Fri, 02 Dec 2022 20:18:14 +0000
Message-ID: <204166.c1335804986@nixpkgs.nixlore.dev>
In-Reply-To: <204166@nixpkgs.nixlore.dev>
References: <204166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204166#issuecomment-1335804986
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not particularly opposed to this change, but in general having a direct dependency on sudo is likely a packaging bug more than anything. The `sudo` binary installed in the Nix store is not SUID and thus not really useful, it only becomes useful via NixOS suid wrappers.

So I'd be in favor of dropping the problematic dependency instead (or additionally). What do you think?
