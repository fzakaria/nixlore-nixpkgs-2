From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: Fix the database encryption by preloading SQLCipher
Date: Mon, 17 May 2021 14:06:19 +0000
Message-ID: <122926.c842353972@nixpkgs.nixlore.dev>
In-Reply-To: <122926@nixpkgs.nixlore.dev>
References: <122926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122926#issuecomment-842353972
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so just for the record: I'm not in any way proud of `db-reencryption-wrapper.py` (it's a big hack, underdocumented, and not even that well formatted - feel free to improve it) but due to the imminent NixOS 21.05 release and beta testing for that it seems best to merge this now (and the script should at least do it's job and seems better than the alternative). I wouldn't be surprised if there are some unconsidered edge-cases (but at least it works without, an encrypted, and an unencrypted DB) but I've tested it on my main setup so at least it should usually work. I hope it works for everyone else as well and that the script doesn't miss anything that might cause issues later. And in case of issues with the `db-reencryption-wrapper.py` script there's at least `signal-desktop-unwrapped` to avoid it. `db-reencryption-wrapper.py` will likely remain in Nixpkgs for three months (that's how long Signal-Desktop releases are usable) and I'll revert it on NixOS 21.05 as the DB for users of NixOS 20.09 is still encrypted.

---

Before (versions depend on Signal-Desktop, etc.):
```
updateSchema:
  Current user_version: 27;
  Most recent db schema: 27;
  SQLite version: 3.35.2;
  SQLCipher version: undefined;
  (deprecated) schema_version: 160;
```

After:
```
updateSchema:
  Current user_version: 27;
  Most recent db schema: 27;
  SQLite version: 3.34.1;
  SQLCipher version: 4.4.3 community;
  (deprecated) schema_version: 160;
```
