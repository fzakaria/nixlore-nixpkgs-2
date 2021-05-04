From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Tue, 04 May 2021 21:37:42 +0000
Message-ID: <121728.c832264955@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832264955
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as of ff43bbe 
```
drwx------  2 matrix-dendrite matrix-dendrite  60 May  4 21:33 .
-r--r--r--  1 matrix-dendrite matrix-dendrite 279 May  4 21:33 dendrite.yaml
```

as of this PR
```
drwx------  2 matrix-dendrite matrix-dendrite  60 May  4 21:33 .
-rw-r--r--  1 matrix-dendrite matrix-dendrite 279 May  4 21:30 dendrite.yaml
```

I'm opposed to reverting it, I don't believe any of the sandboxing/permission issues are user-facing. Other modules leak secrets via the nix store (I'm guessing your argument is that this could be leaked via environmentfile), and having this secret is not a necessity for using the module (it only lets you restrict registrations, which you can also achieve via a reverse proxy with login requirements). I'm not in any position to challenge you on this. I'm happy to gradually add tests/improve the security of the module.

I'm not familiar enough with how dynamicuser works to know an immediate solution for environmentfile, I didn't think it was persistent.
