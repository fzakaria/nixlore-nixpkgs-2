From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sourcehut: metasrht-api cannot open pgp-privkey
Date: Sun, 12 Jun 2022 17:09:55 +0000
Message-ID: <177423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177423
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
metasrht-api.service fails to open PGP private key:
```console
# journalctl -u metasrht-api.service
...
Jun 12 16:33:53 brno systemd[1]: Started sourcehut metasrht-api service.
Jun 12 16:33:53 brno metasrht-api[576331]: panic: open /var/lib/sourcehut/private.pgp: no such file or directory
Jun 12 16:33:53 brno metasrht-api[576331]: goroutine 1 [running]:
Jun 12 16:33:53 brno metasrht-api[576331]: git.sr.ht/~sircmpwn/core-go/email.NewQueue(0xc12f00)
Jun 12 16:33:53 brno metasrht-api[576331]:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20220530120843-d0bf1153ada4/email/worker.go:192 +0x3e8
Jun 12 16:33:53 brno metasrht-api[576331]: git.sr.ht/~sircmpwn/core-go/server.(*Server).WithDefaultMiddleware(0xc000306a10)
Jun 12 16:33:53 brno metasrht-api[576331]:         git.sr.ht/~sircmpwn/core-go@v0.0.0-20220530120843-d0bf1153ada4/server/server.go:174 +0x30c
Jun 12 16:33:53 brno metasrht-api[576331]: main.main()
Jun 12 16:33:53 brno metasrht-api[576331]:         git.sr.ht/~sircmpwn/meta.sr.ht/api/server.go:40 +0x3ac
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Generate PGP key pair and put them in /var/lib/sourcehut/{private,public}.pgp
2. Set up services.sourcehut using the key pair like so: https://git.sr.ht/~cnx/loang-nixos/commit/36e2a7b1c07d
3. Rebuild the derivation

### Expected behavior
metasrht-api.service open the private key without any error

### Additional context
Problem remains when /var/lib/sourcehut/private.pgp has mode 644 (parent directories 755).

### Notify maintainers
@ju1m and @tomberek

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

- system: `"x86_64-linux"`
- host os: `Linux 5.10.98.23-livepatched, NixOS, 22.11 (Raccoon), 22.11pre384739.90cd5459a1f`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.9.1`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177423
