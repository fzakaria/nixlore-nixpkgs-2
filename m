From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Thu, 14 Apr 2022 09:18:15 +0000
Message-ID: <166010.r942005549@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#pullrequestreview-942005549
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested the PR on my MBP and `pcsclite` seems to be needed on darwin as well.
However the build still fails due to issues I don't quite understand:

Build errors on darwin
```make
/tmp/nix-build-keepassxc-2.7.1.drv-1/source/src/keys/drivers/YubiKeyInterfacePCSC.cpp:73:16:warning: comparison of integers of different signs: 'RETVAL' (aka 'unsigned int') and 'LONG'(aka 'int') [-Wsign-compare]
        if (rv == SCARD_E_SERVICE_STOPPED) {
            ~~ ^  ~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-keepassxc-2.7.1.drv-1/source/src/keys/drivers/YubiKeyInterfacePCSC.cpp:187:32: warning: comparison of integers of different signs: 'RETVAL' (aka 'unsigned int') and 'LONG' (aka 'int') [-Wsign-compare]
                    if (rv_act == SCARD_W_RESET_CARD) {
                        ~~~~~~ ^  ~~~~~~~~~~~~~~~~~~
/tmp/nix-build-keepassxc-2.7.1.drv-1/source/src/keys/drivers/YubiKeyInterfacePCSC.cpp:495:17: error: return type 'int' must match previous return type 'unsigned int' when lambda expression has unspecified explicit return type
                return SCARD_E_FILE_NOT_FOUND;
                ^
/tmp/nix-build-keepassxc-2.7.1.drv-1/source/src/keys/drivers/YubiKeyInterfacePCSC.cpp:473:16: error: no matching function for call to 'transactRetry'
        return transactRetry(handle.first, [&handle, &slot_cmd, &input, &output]() {
               ^~~~~~~~~~~~~
/tmp/nix-build-keepassxc-2.7.1.drv-1/source/src/keys/drivers/YubiKeyInterfacePCSC.cpp:174:12: note: candidate function not viable: no known conversion from '(lambda at /tmp/nix-build-keepassxc-2.7.1.drv-1/source/src/keys/drivers/YubiKeyInterfacePCSC.cpp:473:44)' to 'const std::function<RETVAL ()>' (aka 'const function<unsigned int ()>') for 2nd argument
    RETVAL transactRetry(SCARDHANDLE handle, const std::function<RETVAL()>& atomic_action)
           ^
/tmp/nix-build-keepassxc-2.7.1.drv-1/source/src/keys/drivers/YubiKeyInterfacePCSC.cpp:745:16: warning: comparison of integers of different signs: 'unsigned int' and 'LONG' (aka 'int') [-Wsign-compare]
        if (rv == SCARD_W_CARD_NOT_AUTHENTICATED) {
            ~~ ^  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-keepassxc-2.7.1.drv-1/source/src/keys/drivers/YubiKeyInterfacePCSC.cpp:748:23: warning: comparison of integers of different signs: 'unsigned int' and 'LONG' (aka 'int') [-Wsign-compare]
        } else if (rv == SCARD_E_FILE_NOT_FOUND) {
                   ~~ ^  ~~~~~~~~~~~~~~~~~~~~~~
4 warnings and 2 errors generated.
make[2]: *** [src/CMakeFiles/keepassx_core.dir/build.make:2687: src/CMakeFiles/keepassx_core.dir/keys/drivers/YubiKeyInterfacePCSC.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:650: src/CMakeFiles/keepassx_core.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
error: builder for '/nix/store/9y01hd1gbrpjia56f62w5ixhx44vbv71-keepassxc-2.7.1.drv' failed with exit code 2
```
In case you have an idea how to troubleshoot this, I can test any changes on my darwin machine.
