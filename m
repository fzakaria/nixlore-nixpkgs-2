From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic: allowAliases should default to false if unset
Date: Sun, 07 Feb 2021 03:43:36 +0000
Message-ID: <112256.c774588212@nixpkgs.nixlore.dev>
In-Reply-To: <112256@nixpkgs.nixlore.dev>
References: <112256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112256#issuecomment-774588212
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
error: attribute 'allowAliases' missing

       at /home/vin/workspace/vcs/nixpkgs/master/pkgs/stdenv/generic/default.nix:156:16:

          155|       # Slated for deprecation in 21.11
          156|       lib = if config.allowAliases then builtins.trace
             |                ^
          157|         ( "Warning: `stdenv.lib` is deprecated and will be removed in the next release."
```

After:

```
error: `stdenv.lib` is a deprecated alias for `pkgs.lib`
```
