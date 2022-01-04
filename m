From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: speechd reports no voices for festival lite
Date: Tue, 04 Jan 2022 12:17:08 +0000
Message-ID: <153467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153467
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004742345, `flite` backend lists no voices:

```ShellSession
$ env $(nix-build -A speechd --no-out-link)/bin/spd-say -o flite -L
                     NAME                 LANGUAGE                  VARIANT
```

even though

```ShellSession
$ env $(nix-build -A speechd --no-out-link)/bin/spd-say 'Hello word! I am testing the speech dispatcher output modules.' -o flite
```

speaks just fine.

This prevents Firefox’s narrate feature from working when speechd is configured to use flite backend.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153467
