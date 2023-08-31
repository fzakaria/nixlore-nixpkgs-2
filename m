From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.12 -> 7.2.0
Date: Thu, 31 Aug 2023 11:36:05 +0000
Message-ID: <252366.c1700872790@nixpkgs.nixlore.dev>
In-Reply-To: <252366@nixpkgs.nixlore.dev>
References: <252366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252366#issuecomment-1700872790
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252366` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- discourse
- discourseAllPlugins
- netbox_3_3

  4 packages failed to build:

- python310Packages.python-redis-lock
- python310Packages.python-redis-lock.dist
- python311Packages.python-redis-lock
- python311Packages.python-redis-lock.dist

  43 packages built:

- baserow
- baserow.dist
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- irrd
- irrd.dist
- mailman-web
- mailman-web.dist
- netbox
- peering-manager
- python310Packages.django-cacheops
- python310Packages.django-cacheops.dist
- python310Packages.django-q
- python310Packages.django-q.dist
- python310Packages.django-redis
- python310Packages.django-redis.dist
- python310Packages.logutils
- python310Packages.logutils.dist
- python310Packages.pecan
- python310Packages.pecan.dist
- python311Packages.django-cacheops
- python311Packages.django-cacheops.dist
- python311Packages.django-q
- python311Packages.django-q.dist
- python311Packages.django-redis
- python311Packages.django-redis.dist
- python311Packages.logutils
- python311Packages.logutils.dist
- python311Packages.pecan
- python311Packages.pecan.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- redis
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- suricata

Error log:
<pre>
error: builder for '/nix/store/4fj6z9x2nl5f2dbxnvxa9khc2fkd2kdk-python3.10-python-redis-lock-4.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR tests/test_redis_lock.py::test_given_id[decode_responses=False-decode_responses=False] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > ERROR tests/test_redis_lock.py::test_locked_method[decode_responses=True-decode_responses=True] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > ERROR tests/test_redis_lock.py::test_locked_method[decode_responses=True-decode_responses=False] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > ERROR tests/test_redis_lock.py::test_locked_method[decode_responses=False-decode_responses=True] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > ERROR tests/test_redis_lock.py::test_locked_method[decode_responses=False-decode_responses=False] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > FAILED tests/test_redis_lock.py::test_expire_int_conversion - AttributeError: 'object' object has no attribute 'register_script'
       > FAILED tests/test_redis_lock.py::test_strict_check - AttributeError: 'object' object has no attribute 'register_script'
       > FAILED tests/test_redis_lock.py::test_borken_expires - AttributeError: 'object' object has no attribute 'register_script'
       > ===== 3 failed, 3 skipped, 1 deselected, 167 errors in 29250.34s (8:07:30) =====
       > /nix/store/1qxkj91n172qnypdrqdybh4p203nax7g-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/4fj6z9x2nl5f2dbxnvxa9khc2fkd2kdk-python3.10-python-redis-lock-4.0.0.drv'.
error: builder for '/nix/store/imkpn8sn4g1xvvssg1vav1n4s90qzsq1-python3.11-python-redis-lock-4.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR tests/test_redis_lock.py::test_given_id[decode_responses=False-decode_responses=False] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > ERROR tests/test_redis_lock.py::test_locked_method[decode_responses=True-decode_responses=True] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > ERROR tests/test_redis_lock.py::test_locked_method[decode_responses=True-decode_responses=False] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > ERROR tests/test_redis_lock.py::test_locked_method[decode_responses=False-decode_responses=True] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > ERROR tests/test_redis_lock.py::test_locked_method[decode_responses=False-decode_responses=False] - AssertionError: Waited 2.00secs but ['ready to accept connections'] did not...
       > FAILED tests/test_redis_lock.py::test_expire_int_conversion - AttributeError: 'object' object has no attribute 'register_script'
       > FAILED tests/test_redis_lock.py::test_strict_check - AttributeError: 'object' object has no attribute 'register_script'
       > FAILED tests/test_redis_lock.py::test_borken_expires - AttributeError: 'object' object has no attribute 'register_script'
       > ====== 3 failed, 3 skipped, 1 deselected, 167 errors in 562.69s (0:09:22) ======
       > /nix/store/1qxkj91n172qnypdrqdybh4p203nax7g-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/imkpn8sn4g1xvvssg1vav1n4s90qzsq1-python3.11-python-redis-lock-4.0.0.drv'.
error: 2 dependencies of derivation '/nix/store/vg7y3sz21by0131gi4nc4hv6r91qb2w7-review-shell.drv' failed to build
</pre>
</details
