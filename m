From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dontmerge: tracker: enable test on darwin
Date: Tue, 02 May 2023 09:11:19 +0000
Message-ID: <229437.c1531139977@nixpkgs.nixlore.dev>
In-Reply-To: <229437@nixpkgs.nixlore.dev>
References: <229437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229437#issuecomment-1531139977
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test runs fine on https://github.com/bobby285271/g-date-time-format-test/actions/runs/4859448026/jobs/8662094689, I assume the bus-query-cancellation failure is something we should investigate :upside_down_face:

Edit: Ah it's not a timeout, it's just failed...
```
14/38 tracker:functional+ipc / bus-query-cancellation         FAIL            0.57s   killed by signal 5 SIGTRAP
>>> PYTHONPATH=/private/tmp/nix-build-tracker-3.5.1.drv-0/tracker-3.5.1/utils:/nix/store/5pl9rn64m8h6im3l2f4rdxwf9yb29w6v-meson-1.1.0/lib/python3.10/site-packages:/nix/store/85b3z487cczapg8kf8i0952p9pq0ivdw-asciidoc-10.2.0/lib/python3.10/site-packages:/nix/store/qvn0pb2mmbyp4rr9hmfv69xcla54l8xp-python3-3.10.11/lib/python3.10/site-packages:/nix/store/vs4hi6biqa803w1g8gm4yq4nnrdcsw35-gi-docgen-2023.1/lib/python3.10/site-packages:/nix/store/wg9rb9vaqr5vj8gvn8724l2xpckcf4a8-python3-3.10.11-env/lib/python3.10/site-packages TRACKER_DEBUG=fts-integrity GI_TYPELIB_PATH=/private/tmp/nix-build-tracker-3.5.1.drv-0/tracker-3.5.1/build/src/libtracker-sparql:/nix/store/k9bdy936yll10z8xcld619589jd52c9k-gobject-introspection-1.76.1/lib/girepository-1.0:/nix/store/ah5yz9n6jn09ra1i1lxgm860wlxyhbqg-libsoup-2.74.3/lib/girepository-1.0:/nix/store/pxl38hdxffzxjimprk1mv97lj0yip1w3-libsoup-3.4.1/lib/girepository-1.0:/nix/store/akj66ymsa41rhv8lq4gfbg8ki224vg3v-json-glib-1.6.6/lib/girepository-1.0 GIO_USE_VFS=local LD_LIBRARY_PATH=/private/tmp/nix-build-tracker-3.5.1.drv-0/tracker-3.5.1/build/src/libtracker-sparql TRACKER_LANGUAGE_STOP_WORDS_DIR=/private/tmp/nix-build-tracker-3.5.1.drv-0/tracker-3.5.1/src/libtracker-common/stop-words MALLOC_PERTURB_=192 LANG=en_GB.utf-8 TRACKER_FUNCTIONAL_TEST_CONFIG=/private/tmp/nix-build-tracker-3.5.1.drv-0/tracker-3.5.1/build/tests/functional-tests/config/configuration.json /private/tmp/nix-build-tracker-3.5.1.drv-0/tracker-3.5.1/build/tests/functional-tests/test_ipc/test-bus-query-cancellation
 ✀  
TAP version 13
# random seed: R02Sf03d08b899928a92e8692d2941dfe748
1..1
# Start of libtracker-sparql tests
# Start of tracker tests
# Bug Reference: https://bugzilla.gnome.org/show_bug.cgi?id=737023
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
# Tracker-DEBUG: Checking for adequate disk space to create databases, 34.4 GB remaining, 5.2 MB required as a minimum
# Tracker-DEBUG: Applying ontologies from /private/tmp/nix-build-tracker-3.5.1.drv-0/tracker-3.5.1/src/ontologies/nepomuk
# Tracker-DEBUG: Saving DB locale as: 'en_GB.utf-8'
not ok /libtracker-sparql/tracker/gb737023 - Tracker-FATAL-CRITICAL: Error writing cursor: Error writing to file descriptor: Broken pipe
Bail out!
```
