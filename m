From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Tue, 13 Oct 2020 21:42:41 +0000
Message-ID: <98316.c708025529@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-708025529
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GSConnect now has installed tests and I managed to get every one of them pass except for LAN test. Weirdly, the constructor seems to return undefined.

```
Running test: gsconnect/backends/testLanBackend.test
1..7
not ok 1 A LAN channel service can be started
# Message: TypeError: local is undefined in /nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js (line 46)
# Stack:
#   error properties: Object({ matches: Function })
#   @/nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js:46:9
not ok 2 A LAN channel service can request and accept channels
# Message: TypeError: local is undefined in /nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js (line 54)
# Stack:
#   error properties: Object({ matches: Function })
#   @/nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js:54:25
not ok 3 A LAN channel service tracks active channels
# Message: TypeError: local is undefined in /nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js (line 79)
# Stack:
#   error properties: Object({ matches: Function })
#   @/nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js:79:9
not ok 4 A LAN channel service produces channels that can transfer packets
# Message: TypeError: localChannel is undefined in /nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js (line 94)
# Stack:
#   error properties: Object({ matches: Function })
#   @/nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js:94:13
not ok 5 A LAN channel service produces channels that can transfer payloads
# Message: Error: Invalid value 'undefined' for property channel in object initializer. in /nix/store/pcn1xm4r1fqh7446s72fykrwhwbhgq93-gnome-shell-gsconnect-43/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/core.js (line 504)
# Stack:
#   error properties: Object({ matches: Function })
#   _init@/nix/store/pcn1xm4r1fqh7446s72fykrwhwbhgq93-gnome-shell-gsconnect-43/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/core.js:504:15
#   @/nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js:109:35
not ok 6 A LAN channel service can be stopped
# Message: TypeError: local is undefined in /nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js (line 129)
# Stack:
#   error properties: Object({ matches: Function })
#   @/nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js:129:9
not ok 7 A LAN channel service closes active channels when stopped
# Message: TypeError: local is undefined in /nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js (line 137)
# Stack:
#   error properties: Object({ matches: Function })
#   @/nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js:137:9
not ok - An error was thrown outside a test
# TLS support is not available in /nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js (line 17)
not ok - An error was thrown outside a test
# TypeError: local is undefined in /nix/store/sdl5nrklbl23lrmfzc0ccn89chzwlwf6-gnome-shell-gsconnect-43-installedTests/libexec/installed-tests/gsconnect/backends/testLanBackend.js (line 41)
FAIL: gsconnect/backends/testLanBackend.test (Child process exited with code 1)

```
