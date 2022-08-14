From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr: fix build on darwin
Date: Sun, 14 Aug 2022 19:31:24 +0000
Message-ID: <185707.c1214435915@nixpkgs.nixlore.dev>
In-Reply-To: <185707@nixpkgs.nixlore.dev>
References: <185707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185707#issuecomment-1214435915
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a broken symlink `libgcr-3.so -> libgcr-ui-3.so`:

```
[nix-shell:~/.cache/nixpkgs-review/pr-185707]$ ls -l results/gcr/lib
total 1476
dr-xr-xr-x 5 smancill admin    160 Dec 31  1969 girepository-1.0
lrwxr-xr-x 1 smancill admin     16 Dec 31  1969 libgck-1.dylib -> libgck-1.0.dylib
-r-xr-xr-x 1 smancill admin 268620 Dec 31  1969 libgck-1.0.dylib
lrwxr-xr-x 1 smancill admin     14 Dec 31  1969 libgcr-3.so -> libgcr-ui-3.so
lrwxr-xr-x 1 smancill admin     21 Dec 31  1969 libgcr-base-3.dylib -> libgcr-base-3.1.dylib
-r-xr-xr-x 1 smancill admin 733636 Dec 31  1969 libgcr-base-3.1.dylib
lrwxr-xr-x 1 smancill admin     19 Dec 31  1969 libgcr-ui-3.dylib -> libgcr-ui-3.1.dylib
-r-xr-xr-x 1 smancill admin 501088 Dec 31  1969 libgcr-ui-3.1.dylib
```
