From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Tue, 06 Apr 2021 21:30:14 +0000
Message-ID: <116758.c814451803@nixpkgs.nixlore.dev>
In-Reply-To: <116758@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#issuecomment-814451803
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's really hard especially if we are relying on generating the ZIP distribution target.
https://wiki.debian.org/ReproducibleBuilds/TimestampsInZip
> Zip files record mtimes of packed files. When files are generated during the build, it will prevent reproducibility.

That's why Nix created it's own reproducible archive format. :/

```
The NAR format, developed exclusively for the Nix package manager, is a fully deterministic
and reproducible alternative to the tar archive format. It is used to serialize
and deserialize filesystem objects, such as files and directories and symlinks, in and out of the Nix store.
Unlike tar, .nar archives have the following properties:

- Deterministic ordering when unpacking files
- Fully specified, no undefined or implementation-specific behavior
- Strips out non-reproducible file metadata (creation time, last access time, owner and group IDs, all file mode permissions except for executable) before packing and normalizes them at unpacking time
- Strips out the setuid and sticky bits along with all filesystem-specific extended attributes before packing
```
