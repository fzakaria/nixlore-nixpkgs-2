From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: Add types for options
Date: Sun, 31 Jan 2021 13:12:42 +0000
Message-ID: <110131.c770380629@nixpkgs.nixlore.dev>
In-Reply-To: <110131@nixpkgs.nixlore.dev>
References: <110131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110131#issuecomment-770380629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I generate my zone files using nix-dns and it outputs a derivation (`types.package`) for the zone file.
```
error: A definition for option `services.bind.zones.[definition 1-entry 1].file' is not of type `string'. Definition values:
- In `/home/pbb/proj/nixfiles/modules/dns': <derivation /nix/store/mrrq2amn0sgwkapk661ak5gk71jvgjcf-0.c.a.4.f.0.a.2.ip6.arpa.zone.drv>
(use '--show-trace' to show detailed location information)
```
Should we change the `.file` option to `with types; oneOf [ str package path ]` or do you think this should not be a supported use case or I would have to put the value in `"${}"` in my config?
