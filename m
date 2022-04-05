From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mastodon-init-db.service fails with glibc 2.34
Date: Tue, 05 Apr 2022 22:22:36 +0000
Message-ID: <167433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167433
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the Mastodon module on `nixos-unstable-small`, the service `mastodon-init-db.service` started to fail reliably inbetween 1eaa0a12120..b4729bad3d1.

```
Apr 05 23:45:48 myserver systemd[1]: Starting mastodon-init-db.service...
Apr 05 23:45:48 myserver mastodon-init-db-start[3873]: /nix/store/234gi4brgmw4ld21d4gi6y9rpcdxf9yy-wrapped-ruby-mastodon-gems-3.5.0/bin/ruby: symbol lookup error: /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libpthread.so.0: undefined symbol: __libc_siglongjmp, version GLIBC_PRIVATE
Apr 05 23:45:48 myserver systemd[1]: mastodon-init-db.service: Main process exited, code=exited, status=127/n/a
Apr 05 23:45:48 myserver systemd[1]: mastodon-init-db.service: Failed with result 'exit-code'.
Apr 05 23:45:48 myserver systemd[1]: Failed to start mastodon-init-db.service.
```

Unfortunately I have no idea on how to approach this. We don't seem to provide Glibc 2.33, so falling back is no option. I also tested wether we could upgrade to Ruby 3.1.1, but that is not supported by upstream and it is unclear wethet that would help.

### Additional context

I somehow expect 97acaf6d65e869abf7dc9e6825aef4c0e7b98432 to be the culprit here.

### Notify maintainers

Any ideas, @Izorkin?
@erictapen @happy-river

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167433
