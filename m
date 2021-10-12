From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pantheon.evince: init
Date: Tue, 12 Oct 2021 12:46:44 +0000
Message-ID: <140828.c940979595@nixpkgs.nixlore.dev>
In-Reply-To: <140828@nixpkgs.nixlore.dev>
References: <140828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140828#issuecomment-940979595
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds and works.

When i rebuild my system from the PR, tracker package fails. Might be unrelated to this change.

```
...
ninja: Entering directory `/build/tracker-3.2.0/build'
ninja: no work to do.
checking for jpeg_destroy_decompress in -ljpeg... yes
checking for jpeglib.h... checking how to run the C preprocessor... gcc -E
yes
 1/33 tracker:functional / ontology-rollback                  OK               0.74s
 2/33 tracker:gvdb / gvdb                                     OK               0.03s
 3/33 tracker:common / file-utils                             OK               0.04s
 4/33 tracker:common / utils                                  OK               0.04s
 5/33 tracker:data / crc32                                    OK               0.04s
 6/33 tracker:functional / group-concat                       OK               1.14s
checking for TIFFReadScanline in -ltiff... yes
 7/33 tracker:data / ontology-error                           OK               0.06s
 8/33 tracker:data / sparql-blank                             OK               0.15s
checking for tiffio.h... yes
 9/33 tracker:functional / collation                          OK               1.54s
10/33 tracker:functional+ipc / bus-query-cancellation         OK               1.36s
11/33 tracker:functional / coalesce                           OK               1.67s
12/33 tracker:functional / distance                           OK               1.67s
13/33 tracker:functional / fts-functions                      OK               1.74s
14/33 tracker:functional / sparql-bugs                        OK               1.79s
15/33 tracker:data / ontology-change                          OK               0.89s
16/33 tracker:functional / graph                              OK               1.92s
17/33 tracker:resource / resource                             FAIL             0.21s   killed by signal 6 SIGABRT
>>> MALLOC_PERTURB_=227 LANG=en_US.UTF8 TRACKER_LANGUAGE_STOP_WORDS_DIR=/build/tracker-3.2.0/src/libtracker-common/stop-words /build/tracker-3.2.0/build/tests/libtracker-sparql/tracker-resource-test
 ✀  
stdout:
# random seed: R02S717bb58fb461507f187fa3b23cbfee59
# Testing Tracker resource abstraction
1..6
# Start of libtracker-sparql tests
# Start of tracker-resource tests
ok 1 /libtracker-sparql/tracker-resource/get_empty
Bail out! Tracker:ERROR:../tests/libtracker-sparql/tracker-resource-test.c:61:test_resource_get_set_simple: 'tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6' should be TRUE
stderr:
**
Tracker:ERROR:../tests/libtracker-sparql/tracker-resource-test.c:61:test_resource_get_set_simple: 'tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6' should be TRUE
```
