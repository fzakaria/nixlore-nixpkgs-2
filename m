From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to check signatures in `updateScript`? Standard solution?
Date: Wed, 06 Apr 2022 12:22:52 +0000
Message-ID: <167525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167525
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote this
https://github.com/NixOS/nixpkgs/pull/161528/files#diff-682a8009a63076efa39b138a1091b2c69d7da595c6f8eaaffb15611a08ac50b6R40-R46

```
  curl "https://downloads.apache.org/$path" >$tmp/src.tar.gz
  curl "https://downloads.apache.org/$path.asc" >$tmp/src.tar.gz.asc
  # See https://downloads.apache.org/cassandra/KEYS
  # Make sure that any new key corresponds to someone on the project
  for key in A4C465FEA0C552561A392A61E91335D77E3E87CB; do
    gpg --trustdb-name "$tmp/trust.db" --batch --recv-keys "$key"
    echo "$key:5:" | gpg --trustdb-name "$tmp/trust.db" --batch --import-ownertrust
  done
  gpg --trustdb-name "$tmp/trust.db" --batch --verify --trust-model direct $tmp/src.tar.gz.asc $tmp/src.tar.gz
```

because I figured trusting all apache KEYS is too susceptible to attack, as it is basically the same as trusting `https://downloads.apache.org`. The point is to have more than one root of trust, right?

We should standardize a solution, validate it and document it in the manual.
 - [ ] turn this logic into a reusable script (package?)
 - [ ] validate it by attacking it, preferably in tests
 - [ ] describe it in the manual

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167525
