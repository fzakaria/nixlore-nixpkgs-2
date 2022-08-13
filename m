From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: 0.11.1 -> 0.13.0
Date: Sat, 13 Aug 2022 04:27:30 +0000
Message-ID: <186312.c1213651648@nixpkgs.nixlore.dev>
In-Reply-To: <186312@nixpkgs.nixlore.dev>
References: <186312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186312#issuecomment-1213651648
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin intel build fails with:
```
/tmp/nix-build-securefs-0.13.0.drv-0/source/sources/unix.cpp:150:20: error: no member named 'futimens' in the global namespace
        int rc = ::futimens(m_fd, ts);
                 ~~^
/tmp/nix-build-securefs-0.13.0.drv-0/source/sources/unix.cpp:405:16: error: no member named 'utimensat' in the global namespace
    int rc = ::utimensat(m_dir_fd, path.c_str(), ts, AT_SYMLINK_NOFOLLOW);
             ~~^
2 errors generated.
make[2]: *** [CMakeFiles/securefs-static.dir/build.make:370: CMakeFiles/securefs-static.dir/sources/unix.cpp.o] Error 1
```

Also the PR name should be `securefs: 0.11.1 -> 0.13.0` according to https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
