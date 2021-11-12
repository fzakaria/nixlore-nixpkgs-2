From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 12 Nov 2021 09:35:05 +0000
Message-ID: <133984.c966957295@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-966957295
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there no upgrade path from the old install to get this working?

@zkjanus, I haven't tried this myself so you're pioneering here, user profiles and databases should upgrade (that's actually what is about to happen in your log), but some things may not for pre-existing repositories, like the `/var/lib/sourcehut/gitsrht/repos/~*/*/hooks/{pre-receive,update,post-update}` [I mentioned earlier](https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-958966614). Thinking about it, I guess I should put this fix in `gitsrht.service`'s preStart.
- I understand that you were using an older version of this PR and that upgrading to the latest fixed the Flask error.
- Concerning the managing of secrets, you now have to pass them using absolute paths, those should be outside the Nix store, but for testing they could be in, as shown in the intro example, by using something like `pkgs.writeText "s3-secret-key" "12345678"`. Note that when the `*srht.service`s are running/starting you'll find the resulting `config.ini` in paths like `/run/sourcehut/metasrht/config.ini` and thus may have a short time window to `grep '.*'-key= /run/sourcehut/metasrht/config.ini`, otherwise you may temporarily:
```
systemd.services.metasrht.preStart = lib.mkForce ''
  sleep 42
  exit 1
'';
```

Do not hesitate to post here again logs of the errors you hit, so that I may help you and that it may help others later.
