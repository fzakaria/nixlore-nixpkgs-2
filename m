From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Wed, 02 Jun 2021 19:05:43 +0000
Message-ID: <124992.c853312337@nixpkgs.nixlore.dev>
In-Reply-To: <124992@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#issuecomment-853312337
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@musfay thanks for the testing! I've also used `adb` today and didn't notice any issues.

I'll merge this now (it works, we finally have a FLOSS package for adb and fastboot, and we can still improve the Nixpkgs expressions later - e.g. to [generate the tarballs](https://github.com/nmeum/android-tools/blob/ec9a74f66d891f3ccf01fbbbf7d753c08dff2e4d/README.md#generating-tarballs) in a reproducible way).

Edit: The Darwin build failure (just for future reference):
https://logs.nix.ci/?key=nixos/nixpkgs.124992&attempt_id=796eb353-3873-4198-a1b7-1763192f1153
```
[ 20%] Building CXX object vendor/CMakeFiles/liblog.dir/logging/liblog/logger_write.cpp.o
/tmp/nix-build-android-tools-31.0.0p1.drv-0/android-tools-31.0.0p1/vendor/logging/liblog/logger_write.cpp:140:36: error: use of undeclared identifier 'getprogname'
  static std::string default_tag = getprogname();
                                   ^
/tmp/nix-build-android-tools-31.0.0p1.drv-0/android-tools-31.0.0p1/vendor/logging/liblog/logger_write.cpp:235:3: error: use of undeclared identifier 'pthread_threadid_np'
  pthread_threadid_np(NULL, &tid);
  ^
2 errors generated.
make[2]: *** [vendor/CMakeFiles/liblog.dir/build.make:134: vendor/CMakeFiles/liblog.dir/logging/liblog/logger_write.cpp.o] Error 1
```
