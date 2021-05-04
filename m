From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Tue, 04 May 2021 22:21:28 +0000
Message-ID: <121728.c832287291@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832287291
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you got the order messed up.

I was confused by this too, but I did not mess up the order. You can verify with the nixos-shell from above.

> I suggest we prefix the command in ExecStartPre with ! (documented here) or, even better, use systemd.services.matrix-dendrite.preStart. In the latter case, we could use the umask command but the semantics of environmentFile would change to a shell script (we'd use source to read it) and the option should be renamed. In both cases, envsubst would run as root and we could thus make the file readable to root only.

I had thought about using preStart in this way, but the implementation/interface of providing an environment file directly seemed cleaner. If you think this is necessary then I guess we have to.

> It would prevent the usage of an insecure secret if you accidentally misspell the variable name in one of the two places, in which case it wouldn't get substituted.

This seems fine to me then.
