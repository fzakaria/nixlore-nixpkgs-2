From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark on MacOS
Date: Sun, 09 Jul 2023 16:06:25 +0000
Message-ID: <103944.c1627759940@nixpkgs.nixlore.dev>
In-Reply-To: <103944@nixpkgs.nixlore.dev>
References: <103944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103944#issuecomment-1627759940
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that the GUI starts on macOS (x86_64-darwin), but fails to load the required libraries, and crashes soon afterward.

Upon opening the application, it presents a modal dialog with the following message:
```
Multiple problems found

The plugin 'usbdump.so' has no "plugin_version" symbol
The plugin 'ethercat.so' has no "plugin_version" symbol
The plugin 'wimax.so' has no "plugin_version" symbol
The plugin 'wimaxasncp.so' has no "plugin_version" symbol
The plugin 'stats_tree.so' has no "plugin_version" symbol
The plugin 'profinet.so' has no "plugin_version" symbol
The plugin 'transum.so' has no "plugin_version" symbol
The plugin 'gryphon.so' has no "plugin_version" symbol
The plugin 'unistim.so' has no "plugin_version" symbol
The plugin 'irda.so' has no "plugin_version" symbol
The plugin 'wimaxmacphy.so' has no "plugin_version" symbol
The plugin 'mate.so' has no "plugin_version" symbol
The plugin 'opcua.so' has no "plugin_version" symbol
The plugin 'g726.so' has no "plugin_version" symbol
The plugin 'g722.so' has no "plugin_version" symbol
The plugin 'opus_dec.so' has no "plugin_version" symbol
The plugin 'g729.so' has no "plugin_version" symbol
The plugin 'l16mono.so' has no "plugin_version" symbol
The plugin 'g711.so' has no "plugin_version" symbol
The plugin 'usbdump.so' has no "plugin_version" symbol…
```
In the main window, it presents this message:
```
Unknown message from dumpcap reading header, try to show it as a string:
  dyld[43838]: Library not loaded: @rpath/libwiretap.13.dylib
  Referenced from: /nix/store/704a2hazgdwcnmjrrh38laiwg2yzzqkl-wireshark-qt-4.0.6/Applications/Wireshark.app/Contents/MacOS/.dumpcap-wrapped
  Reason: tried: '/tmp/nix-build-wireshark-qt-4.0.6.drv-0/source/build/run/libwiretap.13.dylib' (no such file),
                 '/System/Volumes/Preboot/Cryptexes/OS/tmp/nix-build-wireshark-qt-4.0.6.drv-0/source/build/run/libwiretap.13.dylib' (no such file),
                 '/System/Library/Frameworks/libwiretap.13.dylib' (no such file, not in dyld cache),
                 '/System/Volumes/Preboot/Cryptexes/OS/System/Library/Frameworks/libwiretap.13.dylib' (no such file),
                 '/tmp/nix-build-wireshark-qt-4.0.6.drv-0/source/build/run/libwiretap.13.dylib' (no such file),
                 '/System/Volumes/Preboot/Cryptexes/OS/tmp/nix-build-wireshark-qt-4.0.6.drv-0/source/build/run/libwiretap.13.dylib' (no such file),
                 '/System/Library/Frameworks/libwiretap.13.dylib' (no such file, not in dyld cache),
                 '/System/Volumes/Preboot/Cryptexes/OS/System/Library/Frameworks/libwiretap.13.dylib' (no such file),
                 '/usr/local/lib/libwiretap.13.dylib' (no such file),
                 '/usr/lib/libwiretap.13.dylib' (no such file, not in dyld cache)
    Child dumpcap process died: Abort
```
