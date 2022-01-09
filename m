From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Safe and readable ExecStart for systemd proposal
Date: Sun, 09 Jan 2022 10:08:06 +0000
Message-ID: <154123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154123
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`ExecStart` is hard to read and write.
 - Cryptic prefixes
 - Surprising escaping (ref unescaping: #154113, although perhaps a clean slate is preferable https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780763630)

`script` is only suitable for a subset of use cases. (#135557, maybe other problems?)
 - No prefixes
 - No substitutions whatsoever
 - Only `ExecStart`

### Expected behavior

 - Uphold the rule that a string is a string unless explicitly requested to be modified.
 - Use module system `enum`s instead of cryptic prefixes (or perhaps add a `bool` if a prefix can always be combined etc; haven't fully dissected those)
 - Manage expectations: these aren't bash statements

It might look like this:

```nix
systemd.services.foo = {
  execStarts = [  # plural; it's a list
    { mode = "privileged";  # `+` prefix; TODO need to research exactly how prefixes combine
      exe = "echoAll";
      args = [ "$a" { substitute = "%i"; } ];  # escaped by default. not escaped when in { substitute = x; }
    }
  ]
}
```

Maybe even s/args/argv. More explicit, but also cryptic if you don't know C.

### Additional context

`man systemd.service` (Exec* family of fields)
`man systemd.unit` (substitutions)

### Notify maintainers

@NixOS/systemd

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154123
