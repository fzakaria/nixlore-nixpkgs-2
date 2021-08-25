From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblqr-1: darwin add missing carbon framework
Date: Wed, 25 Aug 2021 14:22:48 +0000
Message-ID: <135630.c905545968@nixpkgs.nixlore.dev>
In-Reply-To: <135630@nixpkgs.nixlore.dev>
References: <135630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135630#issuecomment-905545968
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I printed the dependency tree
```
❯ nix-store --query --tree result
/nix/store/nbqk4pdg945sjj7z02ikv6557di1jfnh-liblqr-1-0.4.2
├───/nix/store/68x7vjvn7cs1ql23cp1w6lgglv99x0db-libiconv-50
│   └───/nix/store/68x7vjvn7cs1ql23cp1w6lgglv99x0db-libiconv-50 [...]
├───/nix/store/klkycxlyvkncl5hyczkh3rihq1i64r82-gettext-0.21
│   ├───/nix/store/5m0458wxxb38j9qxb06bf0f0h21cga2q-swift-corefoundation
│   │   ├───/nix/store/p3b5d2w0pkgmbl0z1xkf9kzjwwrzaklb-libxml2-2.9.12
/nix/store/nbqk4pdg945sjj7z02ikv6557di1jfnh-liblqr-1-0.4.2
├───/nix/store/68x7vjvn7cs1ql23cp1w6lgglv99x0db-libiconv-50
│   └───/nix/store/68x7vjvn7cs1ql23cp1w6lgglv99x0db-libiconv-50 [...]
├───/nix/store/klkycxlyvkncl5hyczkh3rihq1i64r82-gettext-0.21
│   ├───/nix/store/5m0458wxxb38j9qxb06bf0f0h21cga2q-swift-corefoundation
│   │   ├───/nix/store/p3b5d2w0pkgmbl0z1xkf9kzjwwrzaklb-libxml2-2.9.12
│   │   │   ├───/nix/store/br68fw49l2fvq84lyjd7mbhrya05gzr3-zlib-1.2.11
│   │   │   │   └───/nix/store/br68fw49l2fvq84lyjd7mbhrya05gzr3-zlib-1.2.11 [...]
│   │   │   └───/nix/store/p3b5d2w0pkgmbl0z1xkf9kzjwwrzaklb-libxml2-2.9.12 [...]
│   │   ├───/nix/store/pmrdaa8b2k3crv2xfn1l5mm8nmcwdjzs-curl-7.76.1
│   │   │   ├───/nix/store/afnydldx12nplz3g9hz61kv47yfd5ya8-brotli-1.0.9-lib
│   │   │   │   └───/nix/store/afnydldx12nplz3g9hz61kv47yfd5ya8-brotli-1.0.9-lib [...]
│   │   │   ├───/nix/store/br68fw49l2fvq84lyjd7mbhrya05gzr3-zlib-1.2.11 [...]
│   │   │   ├───/nix/store/xnfgnm7bas2fnnliplrzcxcvrpy7knpa-openssl-1.1.1k
│   │   │   │   └───/nix/store/xnfgnm7bas2fnnliplrzcxcvrpy7knpa-openssl-1.1.1k [...]
│   │   │   ├───/nix/store/gyd5b24bwqh461y5hpsdvqkl2lhmxnrg-libssh2-1.9.0
│   │   │   │   ├───/nix/store/br68fw49l2fvq84lyjd7mbhrya05gzr3-zlib-1.2.11 [...]
│   │   │   │   ├───/nix/store/xnfgnm7bas2fnnliplrzcxcvrpy7knpa-openssl-1.1.1k [...]
│   │   │   │   └───/nix/store/gyd5b24bwqh461y5hpsdvqkl2lhmxnrg-libssh2-1.9.0 [...]
│   │   │   ├───/nix/store/n07y1wqdz5cy6hyg2ch71q54psh8v94b-Libsystem-1238.60.2
│   │   │   │   └───/nix/store/n07y1wqdz5cy6hyg2ch71q54psh8v94b-Libsystem-1238.60.2 [...]
│   │   │   ├───/nix/store/kpl7lbc00l9gcmc1l38k17hvffgrbfl0-libkrb5-1.18
│   │   │   │   ├───/nix/store/n07y1wqdz5cy6hyg2ch71q54psh8v94b-Libsystem-1238.60.2 [...]
│   │   │   │   ├───/nix/store/x7n8m2gwh0aiaslckcyyp6xyz7ysdyyw-bash-4.4-p23
│   │   │   │   │   └───/nix/store/x7n8m2gwh0aiaslckcyyp6xyz7ysdyyw-bash-4.4-p23 [...]
│   │   │   │   └───/nix/store/kpl7lbc00l9gcmc1l38k17hvffgrbfl0-libkrb5-1.18 [...]
│   │   │   ├───/nix/store/yajjbaaqb2mvlc984v1kqsgxxin562p7-nghttp2-1.43.0-lib
│   │   │   │   └───/nix/store/yajjbaaqb2mvlc984v1kqsgxxin562p7-nghttp2-1.43.0-lib [...]
│   │   │   └───/nix/store/pmrdaa8b2k3crv2xfn1l5mm8nmcwdjzs-curl-7.76.1 [...]
│   │   └───/nix/store/si910c24jdvjglky1v6hwh3lfxs1v2pf-ICU-66108
│   │       ├───/nix/store/9cha7s6szpz8j9ps9qv8a26p4j67kxzj-libcxx-7.1.0
│   │       │   ├───/nix/store/l1i28kqds135drg97dnqv74swjm37ly9-libcxxabi-7.1.0
│   │       │   │   └───/nix/store/l1i28kqds135drg97dnqv74swjm37ly9-libcxxabi-7.1.0 [...]
│   │       │   └───/nix/store/9cha7s6szpz8j9ps9qv8a26p4j67kxzj-libcxx-7.1.0 [...]
│   │       └───/nix/store/si910c24jdvjglky1v6hwh3lfxs1v2pf-ICU-66108 [...]
│   ├───/nix/store/68x7vjvn7cs1ql23cp1w6lgglv99x0db-libiconv-50 [...]
│   ├───/nix/store/9cha7s6szpz8j9ps9qv8a26p4j67kxzj-libcxx-7.1.0 [...]
│   ├───/nix/store/x7n8m2gwh0aiaslckcyyp6xyz7ysdyyw-bash-4.4-p23 [...]
│   └───/nix/store/klkycxlyvkncl5hyczkh3rihq1i64r82-gettext-0.21 [...]
├───/nix/store/hklsvd1i69hh7piqjg1677wdd5811zyc-glib-2.68.3
│   ├───/nix/store/68x7vjvn7cs1ql23cp1w6lgglv99x0db-libiconv-50 [...]
│   │       │   │   └───/nix/store/l1i28kqds135drg97dnqv74swjm37ly9-libcxxabi-7.1.0 [...]
│   │       │   └───/nix/store/9cha7s6szpz8j9ps9qv8a26p4j67kxzj-libcxx-7.1.0 [...]
│   │       └───/nix/store/si910c24jdvjglky1v6hwh3lfxs1v2pf-ICU-66108 [...]
│   ├───/nix/store/68x7vjvn7cs1ql23cp1w6lgglv99x0db-libiconv-50 [...]
│   ├───/nix/store/9cha7s6szpz8j9ps9qv8a26p4j67kxzj-libcxx-7.1.0 [...]
│   ├───/nix/store/x7n8m2gwh0aiaslckcyyp6xyz7ysdyyw-bash-4.4-p23 [...]
│   └───/nix/store/klkycxlyvkncl5hyczkh3rihq1i64r82-gettext-0.21 [...]
├───/nix/store/hklsvd1i69hh7piqjg1677wdd5811zyc-glib-2.68.3
│   ├───/nix/store/68x7vjvn7cs1ql23cp1w6lgglv99x0db-libiconv-50 [...]
│   ├───/nix/store/6mzggdk0myfii61xdzw0h6ixvfkyf9gd-pcre-8.44
│   │   └───/nix/store/6mzggdk0myfii61xdzw0h6ixvfkyf9gd-pcre-8.44 [...]
│   ├───/nix/store/br68fw49l2fvq84lyjd7mbhrya05gzr3-zlib-1.2.11 [...]
│   ├───/nix/store/klkycxlyvkncl5hyczkh3rihq1i64r82-gettext-0.21 [...]
│   ├───/nix/store/n07y1wqdz5cy6hyg2ch71q54psh8v94b-Libsystem-1238.60.2 [...]
│   ├───/nix/store/zc4niicck8r5a9z7rjjbhxdwch6h4sbq-libffi-3.4.2
│   │   └───/nix/store/zc4niicck8r5a9z7rjjbhxdwch6h4sbq-libffi-3.4.2 [...]
│   └───/nix/store/hklsvd1i69hh7piqjg1677wdd5811zyc-glib-2.68.3 [...]
├───/nix/store/sr8ywb4gnf8lils76z3ylxifqmra6cif-glib-2.68.3-dev
│   ├───/nix/store/68x7vjvn7cs1ql23cp1w6lgglv99x0db-libiconv-50 [...]
│   ├───/nix/store/x7n8m2gwh0aiaslckcyyp6xyz7ysdyyw-bash-4.4-p23 [...]
│   ├───/nix/store/klkycxlyvkncl5hyczkh3rihq1i64r82-gettext-0.21 [...]
│   ├───/nix/store/hklsvd1i69hh7piqjg1677wdd5811zyc-glib-2.68.3 [...]
│   ├───/nix/store/f11pzxy9l8y1bas141gk7wyr743nk007-glib-2.68.3-bin
│   │   ├───/nix/store/klkycxlyvkncl5hyczkh3rihq1i64r82-gettext-0.21 [...]
│   │   └───/nix/store/hklsvd1i69hh7piqjg1677wdd5811zyc-glib-2.68.3 [...]
│   ├───/nix/store/h094rw15arpvlqpivh5k08wsxynrawwn-libffi-3.4.2-dev
│   │   ├───/nix/store/zc4niicck8r5a9z7rjjbhxdwch6h4sbq-libffi-3.4.2 [...]
│   │   └───/nix/store/h094rw15arpvlqpivh5k08wsxynrawwn-libffi-3.4.2-dev [...]
│   ├───/nix/store/s1h4f1dxljlhqmb3l7gq4n1ypyyb017z-python3-3.9.6
│   │   ├───/nix/store/5m0458wxxb38j9qxb06bf0f0h21cga2q-swift-corefoundation [...]
│   │   ├───/nix/store/x7n8m2gwh0aiaslckcyyp6xyz7ysdyyw-bash-4.4-p23 [...]
│   │   ├───/nix/store/1c96i8v2hx7mscdsdfpkarfq1agjxxrk-configd-453.19
│   │   │   ├───/nix/store/5m0458wxxb38j9qxb06bf0f0h21cga2q-swift-corefoundation [...]
│   │   │   ├───/nix/store/x7n8m2gwh0aiaslckcyyp6xyz7ysdyyw-bash-4.4-p23 [...]
│   │   │   ├───/nix/store/zzm7a0wsg0ncwa206sqja0bcqi8316nk-Security-55471.14.18
│   │   │   └───/nix/store/1c96i8v2hx7mscdsdfpkarfq1agjxxrk-configd-453.19 [...]
│   │   ├───/nix/store/6kgfmzx90c1a6afqnbkz6qprkzss476k-mime-types-9
│   │   ├───/nix/store/br68fw49l2fvq84lyjd7mbhrya05gzr3-zlib-1.2.11 [...]
│   │   ├───/nix/store/9880rh06qb7lh1bkfa2h7yim71zidwmk-sqlite-3.35.5
│   │   │   ├───/nix/store/5m0458wxxb38j9qxb06bf0f0h21cga2q-swift-corefoundation [...]
│   │   │   ├───/nix/store/br68fw49l2fvq84lyjd7mbhrya05gzr3-zlib-1.2.11 [...]
│   │   │   └───/nix/store/9880rh06qb7lh1bkfa2h7yim71zidwmk-sqlite-3.35.5 [...]
│   │   ├───/nix/store/cfm5dcf8g43f3ymjkj7gdjxs00jzsv9f-tzdata-2021a
│   │   ├───/nix/store/d9yz9zmqlkxv64kxlshy55s1i7rsssca-bzip2-1.0.6.0.2
│   │   │   └───/nix/store/d9yz9zmqlkxv64kxlshy55s1i7rsssca-bzip2-1.0.6.0.2 [...]
│   │   ├───/nix/store/dy4kvsm4dhi853fig4d31glgr9qrw4za-expat-2.4.1
│   │   │   ├───/nix/store/5m0458wxxb38j9qxb06bf0f0h21cga2q-swift-corefoundation [...]
│   │   │   └───/nix/store/dy4kvsm4dhi853fig4d31glgr9qrw4za-expat-2.4.1 [...]
│   │   ├───/nix/store/hivr2jcvq6gwk68jr4i24zy3jn4q10b3-gdbm-1.20
│   │   │   ├───/nix/store/5m0458wxxb38j9qxb06bf0f0h21cga2q-swift-corefoundation [...]
│   │   │   └───/nix/store/hivr2jcvq6gwk68jr4i24zy3jn4q10b3-gdbm-1.20 [...]
│   │   ├───/nix/store/j1dim0176czk0ny5flx84nkn3xncdc72-xz-5.2.5
│   │   │   └───/nix/store/j1dim0176czk0ny5flx84nkn3xncdc72-xz-5.2.5 [...]
│   │   ├───/nix/store/pc2fdm74sbvgsw878lng8lkz96sxbss1-ncurses-6.2
│   │   │   └───/nix/store/pc2fdm74sbvgsw878lng8lkz96sxbss1-ncurses-6.2 [...]
│   │   ├───/nix/store/wyib95nhhkvzafc9lgr42m4imn9byra7-readline-6.3p08
│   │   │   ├───/nix/store/5m0458wxxb38j9qxb06bf0f0h21cga2q-swift-corefoundation [...]
│   │   │   ├───/nix/store/pc2fdm74sbvgsw878lng8lkz96sxbss1-ncurses-6.2 [...]
│   │   │   └───/nix/store/wyib95nhhkvzafc9lgr42m4imn9byra7-readline-6.3p08 [...]
│   │   ├───/nix/store/xfhd81iczr507anbxhqm9wy08d2app5r-openssl-1.1.1k
│   │   │   ├───/nix/store/5m0458wxxb38j9qxb06bf0f0h21cga2q-swift-corefoundation [...]
│   │   │   └───/nix/store/xfhd81iczr507anbxhqm9wy08d2app5r-openssl-1.1.1k [...]
│   │   ├───/nix/store/zc4niicck8r5a9z7rjjbhxdwch6h4sbq-libffi-3.4.2 [...]
│   │   └───/nix/store/s1h4f1dxljlhqmb3l7gq4n1ypyyb017z-python3-3.9.6 [...]
│   ├───/nix/store/xx9j3x2p9cs319av8m4i72x8702wmhvv-zlib-1.2.11-dev
│   │   ├───/nix/store/br68fw49l2fvq84lyjd7mbhrya05gzr3-zlib-1.2.11 [...]
│   │   └───/nix/store/xx9j3x2p9cs319av8m4i72x8702wmhvv-zlib-1.2.11-dev [...]
│   └───/nix/store/sr8ywb4gnf8lils76z3ylxifqmra6cif-glib-2.68.3-dev [...]
└───/nix/store/nbqk4pdg945sjj7z02ikv6557di1jfnh-liblqr-1-0.4.2 [...]
```

And I couldn't find a dependency that was modified. glib is a dependency, but glib-networking was updated.
