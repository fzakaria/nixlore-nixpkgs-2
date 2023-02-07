From: "aaronArinder" <aaronArinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `rover` 0.5.1 -> 0.11.0, with darwin support
Date: Tue, 07 Feb 2023 20:53:29 +0000
Message-ID: <215180.c1421431465@nixpkgs.nixlore.dev>
In-Reply-To: <215180@nixpkgs.nixlore.dev>
References: <215180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215180#issuecomment-1421431465
X-GitHub-Login: aaronArinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure what's up with that dns failure; for posterity, here's the failure:

```
running 3 tests
test latest_plugins_are_valid_versions ... FAILED
test it_has_nix_installer ... ok
test it_has_windows_installer ... ok
failures:
---- latest_plugins_are_valid_versions stdout ----
thread 'latest_plugins_are_valid_versions' panicked at 'could not send HEAD request to https://github.com/apollographql/federation-rs/releases/download/supergraph@v0.37.1/supergraph-v0.37.1-x86_64-unknown-linux-gnu.tar.gz: error sending request for url (https://github.com/apollographql/federation-rs/releases/download/supergraph@v0.37.1/supergraph-v0.37.1-x86_64-unknown-linux-gnu.tar.gz): error trying to connect: dns error: failed to lookup address information: Temporary failure in name resolution', tests/installers.rs:159:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
failures:
    latest_plugins_are_valid_versions
```

there are two other calls being made in that test doing the same thing (checking tarballs) at the same github repo's release page; I'm hoping it truly is just some intermittent dns blip, but going to keep fiddling with it to see if I can figure out what's wrong
