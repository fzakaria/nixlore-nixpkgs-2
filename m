From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Example for option services.tor.settings.HidServAuth
Date: Mon, 10 May 2021 08:45:34 +0000
Message-ID: <122429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122429
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just upgraded from 20.09 to master, and found that `settings.tor.extraConfig` has been removed, in favour of `settings.tor.settings.*`, per RFC 42.

It's not clear to me how to use services.tor.settings.HidServAuth and each time I've tried, it fails.

### Attempt 1: Make it a list of attrs

```
services.tor.settings.HidServAuth = [
  {
    onion = "foo.onion";
    auth = "code";
  }
];
```

... fails with:

> error: value is a set while a list was expected, at /nix/store/aw790250d452a0m3psqhx91anj2rv6pq-source/lib/strings.nix:110:33

### Attempt 2: Make it an attrset.

```
services.tor.settings.HidServAuth.foo = {
  onion = "foo.onion";
  auth = "code";
};
```

... fails with:

> error: A definition for option `services.tor.settings.HidServAuth' is not of type `list of submodules'

This could be a bug, or I'm misusing. An example for `services.tor.settings.HidServAuth` could help either way. I'm not sure where in the docs to go about finding what a list of submodules should look like. I thought it was just "Attempt 1".

nixpkgs: a4b05310c2602e70b75b59c9189b8fd414c99bef

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122429
