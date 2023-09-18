From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: don't validate mock host key, permit `RequiredRSASize`
Date: Mon, 18 Sep 2023 21:00:52 +0000
Message-ID: <253427.c1724408816@nixpkgs.nixlore.dev>
In-Reply-To: <253427@nixpkgs.nixlore.dev>
References: <253427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253427#issuecomment-1724408816
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This apparently breaks `Match` rules:
```
      Match Group rsync LocalPort 10022
        ForceCommand ${pkgs.rrsync}/bin/rrsync /chroot
```

This at least fails with 
```
'Match LocalPort' in configuration but 'lport' not in connection test specification.
```

In total, I need `sshd -G -T -C lport=22 -f $out` (or `lport=10022`) to make `sshd` happy here. (Originally replied to the Commit, will delete the messages now).
