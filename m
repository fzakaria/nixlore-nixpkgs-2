From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add curl and libxml2 ld_library_path deps
Date: Tue, 28 Feb 2023 04:01:23 +0000
Message-ID: <213500.c1447540542@nixpkgs.nixlore.dev>
In-Reply-To: <213500@nixpkgs.nixlore.dev>
References: <213500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213500#issuecomment-1447540542
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got around to looking at this properly. This works for me overall, but there's some weirdness too. For example, with the current LD_LIBRARY_PATH wrapper, running ldd on the latest reapack, I get the following issues: (correctly resolved libraries skipped)
```
/home/viraptor/.config/REAPER/UserPlugins/reaper_reapack-x86_64.so: /nix/store/24aw9ykmz7hgkwvwf3fq2bv2ilivsm8c-curl-7.87.0/lib/libcurl.so.4: no version information available (required by /home/viraptor/.config/REAPER/UserPlugins/reaper_reapack-x86_64.so)
        libz.so.1 => not found
        libstdc++.so.6 => not found
```

With verbose ldd, these are split into:
```
        /home/viraptor/.config/REAPER/UserPlugins/reaper_reapack-x86_64.so:
                libcurl.so.4 (CURL_OPENSSL_4) => not found
                libstdc++.so.6 (CXXABI_1.3.7) => not found
                (and other libstdc++ version symbols)
```
and indeed, the nix-provided libcurl does not expose the right version.

But... it still works? I strace'd the startup to make sure it's not using the system libcurl and it doesn't:
```
grep libcurl.so /tmp/reaper.strace       
8341  openat(AT_FDCWD, "/nix/store/24aw9ykmz7hgkwvwf3fq2bv2ilivsm8c-curl-7.87.0/lib/libcurl.so.4", O_RDONLY|O_CLOEXEC) = 7
```
