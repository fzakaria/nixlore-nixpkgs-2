From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: download directory creation on zfs filesystems prevents zfs from mounting
Date: Sat, 24 Oct 2020 02:35:49 +0000
Message-ID: <100074.c715659908@nixpkgs.nixlore.dev>
In-Reply-To: <100074@nixpkgs.nixlore.dev>
References: <100074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100074#issuecomment-715659908
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now I worked around it by setting `services.transmission.downloadDirPermissions = "9999";`, which makes the directory creation to fail.

@nagisa another workaround could be to `zfs set overlay=on $dataset`.

```
     overlay=off|on
       Allow mounting on a busy directory or a directory which already contains files or directories. This
       is the default mount behavior for Linux file systems.  For consistency with OpenZFS on other plat‐
       forms overlay mounts are off by default. Set to on to enable overlay mounts.
```
@aanderse well, I did by best to preserve the `downloadDirPermissions` option because removing options often breaks users' config, but I personnally don't mind removing this one. Though I would like to get https://github.com/NixOS/nixpkgs/pull/96655 merged before changing things with this proposal.
