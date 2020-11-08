From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.4.2 -> 3.0.1
Date: Sun, 08 Nov 2020 01:20:17 +0000
Message-ID: <103092.c723516987@nixpkgs.nixlore.dev>
In-Reply-To: <103092@nixpkgs.nixlore.dev>
References: <103092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103092#issuecomment-723516987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Where are you building this? Is your Sandbox on? It builds fine for me on NixOS.

Nix on Debian. /bin/sh is a symlink to /bin/dash which could cause those failures. I also don't have sandbox enabled anymore.

darwin:
```
Undefined symbols for architecture x86_64:
  "std::__1::__fs::filesystem::path::__compare(std::__1::basic_string_view<char, std::__1::char_traits<char> >) const", referenced from:
      report::operator==(report::Command const&, report::Command const&) in Report.cc.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[5]: *** [libreport/CMakeFiles/report_unit_test.dir/build.make:109: libreport/report_unit_test] Error 1
make[4]: *** [CMakeFiles/Makefile2:1385: libreport/CMakeFiles/report_unit_test.dir/all] Error 2
make[4]: *** Waiting for unfinished jobs....
[ 36%] Built target sys_a
[ 36%] Built target rpc_a
make[3]: *** [Makefile:160: all] Error 2
make[2]: *** [CMakeFiles/BearSource.dir/build.make:133: subprojects/Stamp/BearSource/BearSource-build] Error 2
make[1]: *** [CMakeFiles/Makefile2:250: CMakeFiles/BearSource.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
```
