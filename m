From: "erincandescent" <erincandescent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-userdbd: add option to enable
Date: Tue, 19 Jul 2022 11:35:10 +0000
Message-ID: <180952.c1188942786@nixpkgs.nixlore.dev>
In-Reply-To: <180952@nixpkgs.nixlore.dev>
References: <180952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180952#issuecomment-1188942786
X-GitHub-Login: erincandescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `userdbctl` command isn't helpful here, because if it can't talk to `userdbd` it falls back on its own internal implementation of it.

So I think the best bet is to pull in `libvarlink` and do a direct call to the service. Something like checking the following succeeds:
```
varlink call unix:/run/systemd/userdb/io.systemd.Multiplexer/io.systemd.UserDatabase.GetUserRecord '{"uid":0, "service":"io.systemd.Multiplexer"}'
```
