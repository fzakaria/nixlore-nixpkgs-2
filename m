From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Tue, 04 May 2021 22:06:16 +0000
Message-ID: <121728.c832281311@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832281311
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as of this PR
> 
> ```
> drwx------  2 matrix-dendrite matrix-dendrite  60 May  4 21:33 .
> -rw-r--r--  1 matrix-dendrite matrix-dendrite 279 May  4 21:30 dendrite.yaml
> ```

I think you got the order messed up.
Anyway, seems like `Umask` doesn't apply to `ExecStartPre` :-(
However, the permissions on the directory prevent access anyway, so I guess we can just go without it.

> I'm not familiar enough with how dynamicuser works to know an immediate solution for environmentfile, I didn't think it was persistent.

The problem is not persistence, it's that the file `environmentFile` has to be readable by anywone because otherwise the dynamic user wouldn't be allowed to read it.
I suggest we prefix the command in `ExecStartPre` with `!` (documented [here](https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=)) or, even better, use `systemd.services.matrix-dendrite.preStart`. In the latter case, we could use the `umask` command but the semantics of `environmentFile` would change to a shell script (we'd use `source` to read it) and the option should be renamed. In both cases, `envsubst` would run as root and we could thus make the file readable to root only.

> Re: -no-unset/-no-empty I don't know what the advantage would be, just to fail early if environmentfile was malformed?

It would prevent the usage of an insecure secret if you accidentally misspell the variable name in one of the two places, in which case it wouldn't get substituted.
