From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update packages from libimobiledevice repository
Date: Tue, 06 Jun 2023 05:35:28 +0000
Message-ID: <236033.c1577939015@nixpkgs.nixlore.dev>
In-Reply-To: <236033@nixpkgs.nixlore.dev>
References: <236033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236033#issuecomment-1577939015
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a similar PR #235806, but was building on x86_64-linux. There are approximately 250 rebuilds, and it takes forever to check if everything builds correctly. Only managed to build 30 packages in 10 hours, 5 of which failed(( Asked on discourse, waiting on answer.

Failed dependencies (could be more, only built first 30)
<pre>
error: builder for '/nix/store/p86hcxyzpiw1x414n1ji5qxagrmilrij-idevicerestore-1.0.0+date=2022-05-22.drv' failed with exit code 2;
       last 10 log lines:
       >  1075 |         SHA1_Final(tsha1, &sha1ctx);
       >       |         ^~~~~~~~~~
       > /nix/store/80rbkkz1jh3ybsc5r4dz2bmn02vljn1c-openssl-3.0.8-dev/include/openssl/sha.h:51:27: note: declared here
       >    51 | OSSL_DEPRECATEDIN_3_0 int SHA1_Final(unsigned char *md, SHA_CTX *c);
       >       |                           ^~~~~~~~~~
       > make[2]: *** [Makefile:660: idevicerestore-ipsw.o] Error 1
       > make[2]: Leaving directory '/build/source/src'
       > make[1]: *** [Makefile:431: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:363: all] Error 2
       For full logs, run 'nix log /nix/store/p86hcxyzpiw1x414n1ji5qxagrmilrij-idevicerestore-1.0.0+date=2022-05-22.drv'.
error: builder for '/nix/store/aap2cg1zdf49147vdqc9l59c2ibm89m4-libgpod-0.8.3.drv' failed with exit code 2;
       last 10 log lines:
       > /build/libgpod-0.8.3/tools/ipod-lockdown.c:103: undefined reference to `plist_dict_insert_item'
       > /nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: /build/libgpod-0.8.3/tools/ipod-lockdown.c:115: undefined reference to `plist_dict_insert_item'
       > /nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: /build/libgpod-0.8.3/tools/ipod-lockdown.c:120: undefined reference to `plist_dict_insert_item'
       > /nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: /build/libgpod-0.8.3/tools/ipod-lockdown.c:123: undefined reference to `plist_dict_insert_item'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [Makefile:844: ipod-read-sysinfo-extended] Error 1
       > make[2]: Leaving directory '/build/libgpod-0.8.3/tools'
       > make[1]: *** [Makefile:571: all-recursive] Error 1
       > make[1]: Leaving directory '/build/libgpod-0.8.3'
       > make: *** [Makefile:480: all] Error 2
       For full logs, run 'nix log /nix/store/aap2cg1zdf49147vdqc9l59c2ibm89m4-libgpod-0.8.3.drv'.
error: 1 dependencies of derivation '/nix/store/9xga6xhw5jahf8333ihlnm6ndjjmhyk7-gtkpod-2.1.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1bh2m2lm768i6701fqcwsikdsi3i32dj-rhythmbox-3.4.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/455radijwppc3ammqdkxlj9li2syizql-strawberry-1.0.17.drv' failed to build
error: builder for '/nix/store/afmhpw308nw5rpjirqxp6slcp4bbhzg1-usbmuxd-1.1.1+date=2022-04-04.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/src/conf.c:235: undefined reference to `plist_read_from_filename'
       > /nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: /build/source/src/conf.c:259: undefined reference to `plist_write_to_filename'
       > /nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: usbmuxd-conf.o: in function `config_set_device_record':
       > /build/source/src/conf.c:433: undefined reference to `plist_write_to_filename'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [Makefile:438: usbmuxd] Error 1
       > make[2]: Leaving directory '/build/source/src'
       > make[1]: *** [Makefile:426: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:358: all] Error 2
       For full logs, run 'nix log /nix/store/afmhpw308nw5rpjirqxp6slcp4bbhzg1-usbmuxd-1.1.1+date=2022-04-04.drv'.
error: 1 dependencies of derivation '/nix/store/vnl4ca63pa3vivrihga3566crvcdvnkz-ideviceinstaller-1.1.1+date=2022-05-09.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8xqwh8gdrsq35zv257hi53s0zhclbvrm-ifuse-1.1.4+date=2022-04-04.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wjg11n0pylhnfbpmlphx6k9212s8sr5d-rapid-photo-downloader-0.9.34.drv' failed to build
error: builder for '/nix/store/w53gy6j16gqhcpnfdwwi0r3j8ljf5g8b-usbmuxd2-unstable-2022-02-07.drv' failed with exit code 2;
       last 10 log lines:
       >                     ^~~~~~~~~~~~~~~~~
       > /nix/store/5kg8q5vwsql7fi7yidsp8p2vcsyfy96i-libplist-2.3.0-dev/include/plist/plist.h:828:17: note: candidate function not viable: requires 4 arguments, but 3 were provided
       >     plist_err_t plist_from_memory(const char *plist_data, uint32_t length, plist_t *plist, plist_format_t *format);
       >                 ^
       > 1 error generated.
       > make[2]: *** [Makefile:638: usbmuxd-Client.o] Error 1
       > make[2]: Leaving directory '/build/source/usbmuxd2'
       > make[1]: *** [Makefile:433: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:365: all] Error 2
       For full logs, run 'nix log /nix/store/w53gy6j16gqhcpnfdwwi0r3j8ljf5g8b-usbmuxd2-unstable-2022-02-07.drv'
    </pre>

I also switched gnutls to openssl in libimobiledevice, reasons for which I explained in my PR. So if you merge first, it will save me a lot of time)) Since by current estimates it can take up to week to rebuild all on my laptop (probably need to setup a build server). I will just rebase OpenSSL change on top of updates.
