From: "redbaron" <redbaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: first output from multiple outputs isn't assigned to $out
Date: Sun, 30 Mar 2014 10:26:19 +0000
Message-ID: <190907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190907
X-GitHub-Login: redbaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

general builder relies on $out being set, but if derivation declares multiple outputs and none of them has name "out", then sensible behavior is to set $out to name of first one.

```
{ stdenv  }:

stdenv.mkDerivation rec {
  name = "test_out";
  outputs = [ "one" "two" ];
  preHook = "echo '>>>>>>>>>>>' $out";
}
```

PS.we should also add "set -ue" at the top of generic builder to catch such errors, but that probably will break many packages ATM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190907
