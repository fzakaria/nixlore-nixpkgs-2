From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.strings.removePrefix` traces an error when a string looks like a path
Date: Sat, 02 Sep 2023 07:22:56 +0000
Message-ID: <252893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252893
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I would like to use `removePrefix` to remove a path from the beginning of another.
This should be allowed as long as the path is not literal (for example `./file.txt`), and is in the form `"/some/path/to/file.txt"` (quoted).

This happens because [the check](https://github.com/NixOS/nixpkgs/blob/a349c7fa0e6a11c3968d49f16269b8d303ace8da/lib/strings.nix#L626) uses `isPath` which works for strings starting with `/` as well as literals. This check should be more careful so that it allows for strings which are paths, but not for paths which are literal and copied to the store.

I would do this change myself, but it's an issue instead because I am not sure if I'm missing something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252893
