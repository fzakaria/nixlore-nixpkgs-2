From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localstack fails at runtime because of read-only filesystem (nix store)
Date: Tue, 24 Oct 2023 13:09:44 +0000
Message-ID: <245591.c1777175446@nixpkgs.nixlore.dev>
In-Reply-To: <245591@nixpkgs.nixlore.dev>
References: <245591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245591#issuecomment-1777175446
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this myself and found that when running LocalStack in host mode, `FILESYSTEM_ROOT` defaults to `./.filesystem`, which is relative to the executable and therefore in the Nix store. Something like seems to work:
```
FILESYSTEM_ROOT=~/.cache/localstack/volume localstack start
```
Maybe this setting should be part of the installed wrapper.
