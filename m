From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to update modified time on files in docker image
Date: Wed, 19 Oct 2022 19:59:07 +0000
Message-ID: <196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196804
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'd like to update the modified date on some files stored in a docker image I'm building using `buildImage`, but I'm unable to figure out a way to do it.

### Steps To Reproduce
I would expect `extraCommands` to do what I want, but so far it does not. For example, I tried the following to set the modified date to today on all files in the layer:

```
  extraCommands = ''
    # Set modified time on all files to (now - 30 days); otherwise, all modified dates
    # are Jan 1, 1980 and browser's cache these assets indefinitely. Subtracted
    # 30 days in order to avoid clock drift.
    ${fd}/bin/fd . . -t f -x touch -am $(date +%s)
   '';
```

When I inspected the image, all the files were still date Jan 1, 1980.

I tried using `runAsRoot`, but don't have access to a linux machine with `kvm` so I wasn't able to try that.

### Expected behavior
I would expect the files (in the docker image) to have the date I set.


### Additional context
This docker image is used to serve static web content; I don't have ETag support, so the modified date on the file is a useful hint to browser's for caching (and, more importantnly, invalidating their cache).


### Notify maintainers
@roberth @zowoq @SuperSandro2000 

### Metadata

I'm using nixpkgs 21.11 release.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(...): `"home-manager-22.05.tar.gz, nixpkgs, nixpkgs-21.11-darwin-21.11-darwin"`
 - nixpkgs: `/Users/.../.nix-defexpr/channels/nixpkgs````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196804
