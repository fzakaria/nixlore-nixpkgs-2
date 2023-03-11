From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Sat, 11 Mar 2023 15:56:35 +0000
Message-ID: <218143.c1464941147@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1464941147
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, tracker is failing here and other distros:
```
Summary of Failures:

18/38 tracker:sparql / batch                          FAIL             1.05s   killed by signal 11 SIGSEGV
24/38 tracker:core+slow / sparql                      FAIL             2.29s   killed by signal 5 SIGTRAP
33/38 tracker:sparql / statement                      FAIL             1.03s   killed by signal 6 SIGABRT

Ok:                 35  
Expected Fail:      0   
Fail:               3   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0 
```
https://gitlab.gnome.org/GNOME/tracker/-/issues/397
```
16/38 tracker:core / sparql-blank                             OK               1.33s
17/38 tracker:core / insert-or-replace                        OK               1.20s
18/38 tracker:sparql / batch                                  FAIL             1.05s   killed by signal 11 SIGSEGV
>>> TRACKER_LANGUAGE_STOP_WORDS_DIR=/build/tracker-3.5.0.rc/src/libtracker-common/stop-words MALLOC_PERTURB_=247 LANG=en_US.UTF8 LD_LIBRARY_PATH=/build/tracker-3.5.0.rc/build/src/libtracker-sparql TRACKER_DEBUG=fts-integrity /build/tracker-3.5.0.rc/build/tests/libtracker-sparql/tracker-batch-test
 ✀  
TAP version 13
# random seed: R02Sfd1892aef3c26114f54e466cffd1c895
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
# Tracker-DEBUG: Applying ontologies from /build/tracker-3.5.0.rc/src/ontologies/nepomuk
# Tracker-DEBUG: Saving DB locale as: 'C'
# GLib-GIO-DEBUG: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)
# Tracker-DEBUG: Applying ontologies from /build/tracker-3.5.0.rc/src/ontologies/nepomuk
# Tracker-DEBUG: Saving DB locale as: 'C'
1..42
# Start of libtracker-sparql tests
# Start of batch tests
# Start of direct tests
# Start of sparql tests
ok 1 /libtracker-sparql/batch/direct/sparql/insert
ok 2 /libtracker-sparql/batch/direct/sparql/delete
```
```
ok 62 /core/sparql/construct/construct-pattern
# Tracker-DEBUG: Applying ontologies from /build/tracker-3.5.0.rc/tests/core/construct
# Tracker-DEBUG: Saving DB locale as: 'C'
# Tracker-DEBUG: Cleaning up stale resource URIs
ok 63 /core/sparql/construct/construct-with-modifiers
# End of construct tests
# Start of datetime tests
# Tracker-DEBUG: Applying ontologies from /build/tracker-3.5.0.rc/tests/core/datetime
# Tracker-DEBUG: Saving DB locale as: 'C'
not ok /core/sparql/datetime/direct-1 - Tracker-FATAL-ERROR: --- /build/tracker-3.5.0.rc/tests/core/datetime/direct-1.out       2023-03-05 20:02:43.000000000 +0000 +++ -       2023-03-11 15:51:22.153223179 +0000 @@ -1 +1 @@ -"0001-01-01T00:00:00Z" "2020-01-01T00:00:00Z"  "9999-01-01T00:00:00Z" +"1906-06-07T18:35:44Z"  "2020-01-01T00:00:00Z"  "1968-12-23T02:12:16Z"
Bail out!


```
```
ok 25 /libtracker-sparql/statement/direct/datetime-2
ok 26 /libtracker-sparql/statement/direct/cast
ok 27 /libtracker-sparql/statement/direct/cast-2
not ok /libtracker-sparql/statement/direct/rdf_types - Tracker:ERROR:../tests/libtracker-sparql/tracker-statement-test.c:286:rdf_types: assertion failed (tracker_sparql_cursor_get_double (cursor, 2) == 42.2): (42.2 == 42.2)
Bail out!
stderr:
**
Tracker:ERROR:../tests/libtracker-sparql/tracker-statement-test.c:286:rdf_types: assertion failed (tracker_sparql_cursor_get_double (cursor, 2) == 42.2): (42.2 == 42.2)
```
