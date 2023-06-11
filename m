From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: actually build and install the shared libraries version
Date: Sun, 11 Jun 2023 16:16:45 +0000
Message-ID: <237199.c1586235377@nixpkgs.nixlore.dev>
In-Reply-To: <237199@nixpkgs.nixlore.dev>
References: <237199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237199#issuecomment-1586235377
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for completion's sake, I built the commit from Oct 2020 which removed the previously used custom patch for shared libraries building (e13120bb098f25ac552570c2f9ea5908ef102a50):

```
$ nix build 'github:nixos/nixpkgs?rev=e13120bb098f25ac552570c2f9ea5908ef102a50#mupdf'
$ ls result-bin/bin -lah
-r-xr-xr-x 2 root root  35M Jan  1  1970 mupdf-gl
-r-xr-xr-x 2 root root  34M Jan  1  1970 mupdf-x11
-r-xr-xr-x 2 root root  34M Jan  1  1970 mupdf-x11-curl
-r-xr-xr-x 2 root root  34M Jan  1  1970 muraster
-r-xr-xr-x 2 root root  35M Jan  1  1970 mutool
```

So when dropping the custom patch and trying to use upstream's mechanism to use shared libraries, a regression was introduced and never noticed until now... :(
