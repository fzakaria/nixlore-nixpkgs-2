From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fluffychat from unstable cannot use e2e crypto
Date: Sat, 08 Apr 2023 12:39:58 +0000
Message-ID: <225283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225283
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fluffychat cannot use e2e encryption in the new version.
```
flutter: [Matrix] Error initializing encryption Invalid argument(s): Failed to load dynamic library 'libolm.so.3': libolm.so.3: cannot open shared object file: No such file or directory
flutter: dynamic_color: Accent color detected.
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: Invalid argument(s): Failed to load dynamic library 'libcrypto.so.1.1': libcrypto.so.1.1: cannot open shared object file: No such file or directory
#0      _open (dart:ffi-patch/ffi_dynamic_library_patch.dart:11)
#1      new DynamicLibrary.open (dart:ffi-patch/ffi_dynamic_library_patch.dart:22)
#2      libcrypto.<anonymous closure> (package:matrix/src/utils/crypto/ffi.dart:39)
#3      libcrypto (package:matrix/src/utils/crypto/ffi.dart:42)
#4      EVP_sha256 (package:matrix/src/utils/crypto/ffi.dart)
#5      sha256 (package:matrix/src/utils/crypto/native.dart)
#6      Room.requestUser.<anonymous closure> (package:matrix/src/room.dart)
#7      BoxCollection.transaction.<anonymous closure> (package:hive/src/box_collection/box_collection.dart:79)
#8      _rootRun (dart:async/zone.dart:1398)
#9      _CustomZone.run (dart:async/zone.dart:1300)
#10     _runZoned (dart:async/zone.dart:1803)
#11     runZoned (dart:async/zone.dart:1746)
#12     BoxCollection.transaction (package:hive/src/box_collection/box_collection.dart:76)
#13     HiveCollectionsDatabase.transaction (package:matrix/src/database/hive_collections_database.dart:1315)
#14     Room.requestUser (package:matrix/src/room.dart:1617)
<asynchronous suspension>

[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: Invalid argument(s): Failed to load dynamic library 'libcrypto.so.1.1': libcrypto.so.1.1: cannot open shared object file: No such file or directory
#0      _open (dart:ffi-patch/ffi_dynamic_library_patch.dart:11)
#1      new DynamicLibrary.open (dart:ffi-patch/ffi_dynamic_library_patch.dart:22)
#2      libcrypto.<anonymous closure> (package:matrix/src/utils/crypto/ffi.dart:39)
#3      libcrypto (package:matrix/src/utils/crypto/ffi.dart:42)
#4      EVP_sha256 (package:matrix/src/utils/crypto/ffi.dart)
#5      sha256 (package:matrix/src/utils/crypto/native.dart)
#6      Room.requestUser.<anonymous closure> (package:matrix/src/room.dart)
#7      BoxCollection.transaction.<anonymous closure> (package:hive/src/box_collection/box_collection.dart:79)
#8      _rootRun (dart:async/zone.dart:1398)
#9      _CustomZone.run (dart:async/zone.dart:1300)
#10     _runZoned (dart:async/zone.dart:1803)
#11     runZoned (dart:async/zone.dart:1746)
#12     BoxCollection.transaction (package:hive/src/box_collection/box_collection.dart:76)
#13     HiveCollectionsDatabase.transaction (package:matrix/src/database/hive_collections_database.dart:1315)
#14     Room.requestUser (package:matrix/src/room.dart:1617)
<asynchronous suspension>

[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: Invalid argument(s): Failed to load dynamic library 'libcrypto.so.1.1': libcrypto.so.1.1: cannot open shared object file: No such file or directory
#0      _open (dart:ffi-patch/ffi_dynamic_library_patch.dart:11)
#1      new DynamicLibrary.open (dart:ffi-patch/ffi_dynamic_library_patch.dart:22)
#2      libcrypto.<anonymous closure> (package:matrix/src/utils/crypto/ffi.dart:39)
#3      libcrypto (package:matrix/src/utils/crypto/ffi.dart:42)
#4      EVP_sha256 (package:matrix/src/utils/crypto/ffi.dart)
#5      sha256 (package:matrix/src/utils/crypto/native.dart)
#6      Room.requestUser.<anonymous closure> (package:matrix/src/room.dart)
#7      BoxCollection.transaction.<anonymous closure> (package:hive/src/box_collection/box_collection.dart:79)
#8      _rootRun (dart:async/zone.dart:1398)
#9      _CustomZone.run (dart:async/zone.dart:1300)
#10     _runZoned (dart:async/zone.dart:1803)
#11     runZoned (dart:async/zone.dart:1746)
#12     BoxCollection.transaction (package:hive/src/box_collection/box_collection.dart:76)
#13     HiveCollectionsDatabase.transaction (package:matrix/src/database/hive_collections_database.dart:1315)
#14     Room.requestUser (package:matrix/src/room.dart:1617)
<asynchronous suspension>
```
Sorry everyone, I, and the new fluffychat version, broke this. Working on the fix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225283
