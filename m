From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: include apparmor-utils-bin in the command path
Date: Mon, 26 Jun 2023 17:04:25 +0000
Message-ID: <239970.c1607878235@nixpkgs.nixlore.dev>
In-Reply-To: <239970@nixpkgs.nixlore.dev>
References: <239970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239970#issuecomment-1607878235
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this solved my issue but broke other things.

Now when I run `lxc launch ubuntu:jammy` I get the following:

```
Error: Failed instance creation: Failed creating instance from image: Unpack failed: Failed to run: tar --restrict --force-local -C /var/lib/lxd/storage-pools/default/containers/noted-zebra --numeric-owner --xattrs-include=* -Jxf -: Process exited with non-zero value 127 (tar: error while loading shared libraries: libacl.so.1: cannot open shared object file: No such file or directory)
```

If anyone knows why I'd appreciate the nod, otherwise I'll keep digging!
