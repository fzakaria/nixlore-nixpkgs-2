From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs29-macport
Date: Wed, 06 Sep 2023 18:53:43 +0000
Message-ID: <253502.c1708920253@nixpkgs.nixlore.dev>
In-Reply-To: <253502@nixpkgs.nixlore.dev>
References: <253502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253502#issuecomment-1708920253
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Info.plist is gated on `$HAVE_MACGUI` in `configure.ac`:
```bash
MAC_TEMPLATE_FILES=                                                
if test "$HAVE_MACGUI" = "yes"; then                              
    AC_CONFIG_FILES([mac/Emacs.app/Contents/Info.plist:mac/templates/Info.plist.in \
    mac/Emacs.app/Contents/Resources/English.lproj/InfoPlist.strings:mac/templates/InfoPlist.strings.in])
    MAC_TEMPLATE_FILES="mac/templates/Info.plist.in mac/templates/InfoPlist.strings.in"
fi                                                                      
AC_SUBST(MAC_TEMPLATE_FILES)
```
Which is set by checking for `Carbon/Carbon.h`:
```
HAVE_MACGUI=no
if test "${with_mac}" != no; then
  AC_CHECK_HEADER(Carbon/Carbon.h, HAVE_MACGUI=yes)
```
Which, according to `config.log`, fails because of more SDK issues:
```
configure:11303: checking for Carbon/Carbon.h
configure:11303: clang -c -g3 -O2    conftest.c >&5
In file included from conftest.c:93:
In file included from /nix/store/wzvxqp2nm0ivww8f74qbq4bjbf239and-apple-framework-Carbon-11.0.0/Library/Frameworks/Carbon.framework/Headers/Carbon.h:20:
In file included from /nix/store/6dkb6ss4adynkjplmvh7ipmnmpyabk1h-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Headers/CoreS
ervices.h:19:
In file included from /nix/store/3wi5zjg8p8qmqlww2kqkdw9q2vyi18wa-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/C
oreFoundation.h:60:
In file included from /nix/store/3wi5zjg8p8qmqlww2kqkdw9q2vyi18wa-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/C
FPropertyList.h:17:
In file included from /nix/store/3wi5zjg8p8qmqlww2kqkdw9q2vyi18wa-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/C
FStream.h:16:
/nix/store/3wi5zjg8p8qmqlww2kqkdw9q2vyi18wa-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1189:83: error:
 expected ','
    kCFURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0))  API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 11 ), // Mac OS X 1
0.7.3 and later, include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched
                                                                                  ^
/nix/store/3wi5zjg8p8qmqlww2kqkdw9q2vyi18wa-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1190:98: error:
 expected ','
    kCFURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 12 ),
 // Mac OS X 10.7.3 and later, if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted
                                                                                                 ^
/nix/store/3wi5zjg8p8qmqlww2kqkdw9q2vyi18wa-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Headers/CFURL.h:1200:85: error:
 expected ','
    kCFURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1UL << 10 ), // Mac OS X 
10.7.3 and later, use the secure information included at creation time to provide the ability to access the resource in a sandboxed process.
                                                                                    ^
...
```
This is happening because `Carbon/Carbon.h` is still including an old Libsystem, this time from `libgccjit`:
```sh
$ nix why-depends --all .#legacyPackages.x86_64-darwin.emacs28-macport /nix/store/gyp86pwkkxa8p7kppb8n2bzvxni9ww61-Libsystem-1238.60.2/
/nix/store/l9r0j134gkzq31jknyfip4kfcjf3r9db-emacs-mac-macport-28.2
└───/nix/store/qb70bcixfgkjn2dkzl2phd8mylxxqwbq-libgccjit-12.3.0
    └───/nix/store/gyp86pwkkxa8p7kppb8n2bzvxni9ww61-Libsystem-1238.60.2
```
Looks like https://github.com/NixOS/nixpkgs/pull/252244#issuecomment-1703389820 may have produced a non-failing build, but missed this usage of `Libsystem`.
