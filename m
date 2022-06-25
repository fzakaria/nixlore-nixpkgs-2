From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: 0.2.4 -> 0.3.0
Date: Sat, 25 Jun 2022 10:08:26 +0000
Message-ID: <178266.c1166247351@nixpkgs.nixlore.dev>
In-Reply-To: <178266@nixpkgs.nixlore.dev>
References: <178266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178266#issuecomment-1166247351
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does not build because of a dependency:
```
error: builder for '/nix/store/6x2a5qdan1f6ddrqm4m5bamdr8nrd5hs-python3.10-eventlet-0.33.1.drv' failed with exit code 2;
       last 10 log lines:
       > ERROR tests/thread_test.py - AttributeError: module 'collections' has no attr...
       > ERROR tests/timeout_test.py - AttributeError: module 'collections' has no att...
       > ERROR tests/timer_test.py - AttributeError: module 'collections' has no attri...
       > ERROR tests/tpool_test.py - AttributeError: module 'collections' has no attri...
       > ERROR tests/websocket_new_test.py - AttributeError: module 'collections' has ...
       > ERROR tests/websocket_test.py - AttributeError: module 'collections' has no a...
       > ERROR tests/wsgi_test.py - AttributeError: module 'collections' has no attrib...
       > ERROR tests/zmq_test.py - AttributeError: module 'collections' has no attribu...
       > !!!!!!!!!!!!!!!!!!! Interrupted: 39 errors during collection !!!!!!!!!!!!!!!!!!!
       > ======================== 3 warnings, 39 errors in 3.94s ========================
       For full logs, run 'nix log /nix/store/6x2a5qdan1f6ddrqm4m5bamdr8nrd5hs-python3.10-eventlet-0.33.1.drv'.
error: 1 dependencies of derivation '/nix/store/828x00y46j6hgc36900ri0jmk4ar0gk3-python3.10-gunicorn-20.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4ihjxgicmxdrr1k21xnrh640jn10qqv8-powerdns-admin-assets-0.2.5.drv' failed to build
error: 2 dependencies of derivation '/nix/store/h13z5r9c6pbz4235bafaw5c0vyh28i1b-powerdns-admin-0.2.5.drv' failed to build
```
