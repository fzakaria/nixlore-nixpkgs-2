From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemctl --user` is broken in tests
Date: Fri, 29 Jul 2022 13:00:19 +0000
Message-ID: <183629.c1199256913@nixpkgs.nixlore.dev>
In-Reply-To: <183629@nixpkgs.nixlore.dev>
References: <183629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183629#issuecomment-1199256913
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use this to enable lingering for all users;
```
system.activationScripts = {
          enableLingering =
            let touchUserLinger = username: _: "touch /var/lib/systemd/linger/${username}";
            in
            ''
              # remove all existing lingering users
              rm -rf /var/lib/systemd/linger
              mkdir -p /var/lib/systemd/linger
              # enable for the subset of declared users
              ${lib.concatStringsSep "\n" (lib.mapAttrsToList touchUserLinger config.users.users)}
            '';
        };

```
