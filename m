From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Mon, 21 Mar 2022 19:08:30 +0000
Message-ID: <155517.c1074309133@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1074309133
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lists also works, but they can lead to potentially misleading configs. take the setup from earlier, but with a shared key added:
```nix
host-primary = { hostNames = [ "host" "a" ]; ... };
host-secondary = { hostNames = [ "host" "b" ]; ... };
```
in the list scheme with `hostNames` deprecated you'd have to use `b` for the second entry, unless you used `a` for the first one—or create three entries, again duplicating some keys. having the names serve only as documentation here seems preferrable for cases where `host` is the most used name to access a thing.

maybe the best way to go is doing both, lists for keys and allowing `hostNames` again?
