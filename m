From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Sat, 02 Jan 2021 22:33:00 +0000
Message-ID: <107768.c753538136@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-753538136
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to just quickly use ```builtins.fetchTarball```:

```
  src = builtins.fetchTarball {
    url = "https://github.com/scop/${pname}/releases/download/${version}/${pname}-${version}-pax.tar.xz";
    sha256 = "17608v8z6xqfy46ayjsnfw6pmqx7lii3vnfbx974jl3ri5c445lz";
  };
```

but I end up with different checksums:

macOS: 17608v8z6xqfy46ayjsnfw6pmqx7lii3vnfbx974jl3ri5c445lz
Linux: 0hpxx410v3pwh70v6gp27nhcs4383lll57qhsp1460y8jjn2q8h1

Presumably because the unpack still runs into issues with case sensitivity and macOS by default not being case sensitive (as you mentioned in https://github.com/scop/bash-completion/issues/487).
That being said, it still packages fine from that tarball with the current solution (and ignoring that hash).

I guess the only way around that would be to create the fixtures 'on the fly' when running the tests, but that's a pretty big change. I think the workaround (checksum the tarball instead of the unpacked contents) is probably good enough for nix for now.
