From: "elatov" <elatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chrome-remote-desktop: init at unstable-2022-02-03
Date: Mon, 14 Mar 2022 21:13:38 +0000
Message-ID: <157962.c1067299481@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962#issuecomment-1067299481
X-GitHub-Login: elatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like the new version of the deb package depends on a new library, see this on my machine, I had to update the hash as well:

```
> nix-prefetch-url https://dl.google.com/linux/direct/chrome-remote-desktop_current_amd64.deb --type sha256
[16.0 MiB DL]
path is '/nix/store/l38zyksq03qkba7m44k7d3gxlvd7g636-chrome-remote-desktop_current_amd64.deb'
0ci21445azn6hlqwkf8xp7q8z1r5bzl9160icilg2vplwvd39f1c
```

And I am getting this error:

```/nix/store/30h52wy2z50dq4lwnvly90nq1kwlig88-chrome-remote-desktop-unstable-2022-02-03/opt/google/chrome-remote-desktop/chrome-remote-desktop-host: error while loading shared libraries: libremoting_core.so: cannot open shared object file: No such file or directory```
