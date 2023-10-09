From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jujutsu: watchman support broken since 0.10.0
Date: Mon, 09 Oct 2023 09:22:05 +0000
Message-ID: <259950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259950
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Jujutsu 0.10.0 includes watchman support as a default, and I think that Nixpkgs's Cargo feature selection is now breaking that use-case:

 ```
$ jj --config-toml='core.fsmonitor = "watchman"'
Internal error: Failed to snapshot the working copy: Failed to query the filesystem monitor: Cannot query Watchman because jj was not compiled with the `watchman` feature (consider disabling `core.fsmonitor`)
```
### Notify maintainers

@0x4A6F @thoughtpolice @mfrw (author of #259151)

I might put a PR to fix this together on my lunch break in a couple of hours - I think it should work with just the default Cargo features, and possibly adding watchman as a propagated build input.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259950
