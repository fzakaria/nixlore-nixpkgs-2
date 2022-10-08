From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement does not work well with UMask=0077 + non-root user
Date: Sat, 08 Oct 2022 10:16:31 +0000
Message-ID: <147599.c1272285935@nixpkgs.nixlore.dev>
In-Reply-To: <147599@nixpkgs.nixlore.dev>
References: <147599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147599#issuecomment-1272285935
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this error without using specifying a user nor a umask. I've got:
```
    confinement = {
      enable = true;
      packages = [ pkgs.git ];
      mode = "chroot-only"; # (no effect).
    };
```
and a `script` field only.

I see in the journalctl:
```
systemd[1]: Started <my service>
systemd[60366]: Failed to create directory at /var/empty/usr: Operation not permitted
```
`nixos-version: 22.05.20220819.00e376e (Quokka)`.

`/var/empty` appears to have no write permission bit. Which makes some sense if it is to remain empty...
