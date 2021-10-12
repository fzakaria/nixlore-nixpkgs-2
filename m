From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pantheon.evince: init
Date: Tue, 12 Oct 2021 17:08:14 +0000
Message-ID: <140828.c941204442@nixpkgs.nixlore.dev>
In-Reply-To: <140828@nixpkgs.nixlore.dev>
References: <140828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140828#issuecomment-941204442
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>can you reproduce issue repeatedly?

yes. happened in 5/5 cases

>What happens when you try to apply the following patch to tracker

i get a similar issue

```
ninja: Entering directory `/build/tracker/build'
ninja: no work to do.
 1/33 tracker:functional / ontology-rollback                  OK               0.80s
 2/33 tracker:gvdb / gvdb                                     OK               0.05s
 3/33 tracker:common / file-utils                             OK               0.02s
 4/33 tracker:functional / fts-functions                      OK               1.14s
 5/33 tracker:common / utils                                  OK               0.06s
 6/33 tracker:functional+ipc / bus-query-cancellation         OK               0.91s
 7/33 tracker:data / crc32                                    OK               0.10s
 8/33 tracker:data / ontology-error                           OK               0.10s
 9/33 tracker:functional / coalesce                           OK               1.33s
10/33 tracker:data / sparql-blank                             OK               0.17s
11/33 tracker:functional / sparql-bugs                        OK               1.50s
12/33 tracker:functional / group-concat                       OK               1.57s
13/33 tracker:functional / collation                          OK               1.47s
14/33 tracker:functional / distance                           OK               1.63s
15/33 tracker:resource / resource                             OK               0.11s
16/33 tracker:functional / graph                              OK               1.72s
17/33 tracker:data / insert-or-replace                        OK               0.55s
18/33 tracker:data / ontology-change                          OK               0.80s
19/33 tracker:fts / fts                                       OK               0.46s
20/33 tracker:functional / query                              OK               2.17s
21/33 tracker:functional / notifier                           OK               2.12s
22/33 tracker:functional / insertion                          OK               2.40s
23/33 tracker:functional / concurrent-query                   OK               2.89s
24/33 tracker:functional / ontology-changes                   OK               2.83s
25/33 tracker:functional / cli                                OK               3.12s
  CC       testhatchbrush.o
26/33 tracker:functional / portal                             OK               4.76s
  CC       testicocodec.o
27/33 tracker:data+slow / ontology                            OK               4.62s
  CC       testimageattributes.o
  CC       testjpegcodec.o
  CC       testlineargradientbrush.o
28/33 tracker:data / service                                  OK               8.46s
copying path '/nix/store/jqi44id9x20jdk8zmj0fp09ksy5h1699-espeak-ng-1.50' from 'https://cache.nixos.org'...
copying path '/nix/store/r024jclj9p55pp9q8i78p744nnxp98ya-speech-dispatcher-0.10.2' from 'https://cache.nixos.org'...
[168/168] Linking target examples/libtracker-sparql/async-connectionn.p/async-connection.c.ory-cancellation.c.oKa src/libtracker-sparql/tracker-sparql-3.0.vapi
running tests
  CC       testmatrix.o
ninja: Entering directory `/build/tracker/build'
ninja: no work to do.
29/33 tracker:data+slow / sparql                              OK              11.70s
 1/33 tracker:functional / ontology-rollback                  OK               0.92s
 2/33 tracker:gvdb / gvdb                                     OK               0.02s
 3/33 tracker:common / file-utils                             OK               0.03s
 4/33 tracker:common / utils                                  OK               0.02s
 5/33 tracker:data / crc32                                    OK               0.07s
 6/33 tracker:functional / group-concat                       OK               1.21s
 7/33 tracker:data / ontology-error                           OK               0.08s
30/33 tracker:sparql / sparql                                 OK               1.11s
 8/33 tracker:functional / fts-functions                      OK               1.35s
 9/33 tracker:functional+ipc / bus-query-cancellation         OK               1.18s
10/33 tracker:functional / distance                           OK               1.44s
11/33 tracker:data / sparql-blank                             OK               0.19s
12/33 tracker:functional / graph                              OK               1.58s
13/33 tracker:functional / coalesce                           OK               1.69s
14/33 tracker:functional / sparql-bugs                        OK               1.89s
15/33 tracker:resource / resource                             FAIL             0.23s   killed by signal 6 SIGABRT
>>> LANG=en_US.UTF8 TRACKER_LANGUAGE_STOP_WORDS_DIR=/build/tracker/src/libtracker-common/stop-words MALLOC_PERTURB_=253 /build/tracker/build/tests/libtracker-sparql/tracker-resource-test
 ✀  
stdout:
# random seed: R02S0b5bae3a7007bd4302d2a267a24b6ce9
# Testing Tracker resource abstraction
1..6
# Start of libtracker-sparql tests
# Start of tracker-resource tests
ok 1 /libtracker-sparql/tracker-resource/get_empty
Bail out! Tracker:ERROR:../tests/libtracker-sparql/tracker-resource-test.c:61:test_resource_get_set_simple: assertion failed (tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6): (0.6 == 0.6)
stderr:
**
Tracker:ERROR:../tests/libtracker-sparql/tracker-resource-test.c:61:test_resource_get_set_simple: assertion failed (tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6): (0.6 == 0.6)
```
