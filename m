From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: basename of writeFile does not equal passed name
Date: Sun, 28 Nov 2021 20:53:32 +0000
Message-ID: <147769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147769
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
runCommand "test" {} ''
  cp ${writeText "foo.bar" ""} .
  mkdir -p $out
  mv foo.bar $out/
''
```
The above doesn't work because the basename of `outPath` includes the hash.

### Steps To Reproduce

Build the snippet above.

### Expected behavior

- `writeText` creates a directory in the store with the file inside
- `writeText` returns an `outPath` attr that is set to `"${old.outPath}/${name}"`
  This can be done with #119942

### Additional context

This function has siblings that behave the same.

Also mentioned in ##147690

### Notify maintainers

### Metadata

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - writeText
 - writeScript
 - concatText 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147769
