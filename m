From: "keldu" <keldu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Fri, 13 Oct 2023 12:46:44 +0000
Message-ID: <216655.c1761462521@nixpkgs.nixlore.dev>
In-Reply-To: <216655@nixpkgs.nixlore.dev>
References: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655#issuecomment-1761462521
X-GitHub-Login: keldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So. I came back and for now I concluded that soft links are missing for `hip-targets.cmake` 

See 
```
[nix-shell:/nix/store/xpm66hbbyba0w2y95dnjzncidclnmiy8-hip-amd-5.4.4/hip/lib/cmake/hip]$ ll
total 0
lrwxrwxrwx 1 root root 42 Jan  1  1970 hip-config.cmake -> ../../../../lib/cmake/hip/hip-config.cmake
lrwxrwxrwx 1 root root 50 Jan  1  1970 hip-config-version.cmake -> ../../../../lib/cmake/hip/hip-config-version.cmake
```

vs

```
[nix-shell:/nix/store/xpm66hbbyba0w2y95dnjzncidclnmiy8-hip-amd-5.4.4/lib/cmake/hip]$ ll
total 72
dr-xr-xr-x 2 root root  4096 Jan  1  1970 FindHIP
-r--r--r-- 1 root root 33450 Jan  1  1970 FindHIP.cmake
-r--r--r-- 1 root root 13605 Jan  1  1970 hip-config.cmake
-r--r--r-- 1 root root  2878 Jan  1  1970 hip-config-version.cmake
-r--r--r-- 1 root root  4210 Jan  1  1970 hip-targets.cmake
-r--r--r-- 1 root root   859 Jan  1  1970 hip-targets-release.cmake
```

cmake finds the first hip-config.cmake which then tries to find hip-targets.cmake relatively and fails to do so.
