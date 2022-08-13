From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.debugpy build error under aarch64-darwin
Date: Sat, 13 Aug 2022 07:44:42 +0000
Message-ID: <185289.c1213936053@nixpkgs.nixlore.dev>
In-Reply-To: <185289@nixpkgs.nixlore.dev>
References: <185289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185289#issuecomment-1213936053
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the latest hydra builds are ok:
>
> * `python39Packages.debugpy`: https://hydra.nixos.org/build/186233629
> * `python310Packages.debugpy`: https://hydra.nixos.org/build/186218528
>
> Is this still a problem for you?

Yes, still breaks.
Ah, you are linking x86_64 builds and those are indeed working, but I'm referring to aarch64_darwin.
Couldn't find any builds on hydra... but I'm not too familiar with the UI.

My impression is, that there is no successful build, because I'm not hitting the binary cache.
That's what I get, when I attempt to install it now:
```
=================================== FAILURES ===================================
_____________ test_django_breakpoint_no_multiproc[launch-template] _____________
[gw5] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
_______________ test_django_breakpoint_no_multiproc[launch-code] _______________
[gw6] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
_____________ test_django_template_exception_no_multiproc[launch] ______________
[gw7] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
___________________ test_django_breakpoint_multiproc[launch] ___________________
[gw2] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
_____________ test_django_exception_no_multiproc[launch-unhandled] _____________
[gw1] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
______________ test_django_exception_no_multiproc[launch-handled] ______________
[gw0] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
_______________ test_flask_breakpoint_no_multiproc[launch-code] ________________
[gw2] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
_____________ test_flask_breakpoint_no_multiproc[launch-template] ______________
[gw2] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
______________ test_flask_template_exception_no_multiproc[launch] ______________
[gw2] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
______________ test_flask_exception_no_multiproc[launch-handled] _______________
[gw2] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
_____________ test_flask_exception_no_multiproc[launch-unhandled] ______________
[gw2] darwin -- Python 3.10.4 /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin/python3.10
:-1: running the test CRASHED with signal 6
=========================== short test summary info ============================
FAILED tests/debugpy/test_django.py::test_django_breakpoint_no_multiproc[launch-template]
FAILED tests/debugpy/test_django.py::test_django_breakpoint_no_multiproc[launch-code]
FAILED tests/debugpy/test_django.py::test_django_template_exception_no_multiproc[launch]
FAILED tests/debugpy/test_django.py::test_django_breakpoint_multiproc[launch]
FAILED tests/debugpy/test_django.py::test_django_exception_no_multiproc[launch-unhandled]
FAILED tests/debugpy/test_django.py::test_django_exception_no_multiproc[launch-handled]
FAILED tests/debugpy/test_flask.py::test_flask_breakpoint_no_multiproc[launch-code]
FAILED tests/debugpy/test_flask.py::test_flask_breakpoint_no_multiproc[launch-template]
FAILED tests/debugpy/test_flask.py::test_flask_template_exception_no_multiproc[launch]
FAILED tests/debugpy/test_flask.py::test_flask_exception_no_multiproc[launch-handled]
FAILED tests/debugpy/test_flask.py::test_flask_exception_no_multiproc[launch-unhandled]
=========== 11 failed, 758 passed, 438 skipped in 561.98s (0:09:21) ============
I+00.788: debugpy and pydevd logs will be under /private/tmp/nix-build-python3.10-debugpy-1.6.0.drv-0/source/tests/_logs/3.10-64

I+00.835: Test environment for tests-53655

          System paths:
              sys.prefix: /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4
              sys.base_prefix: /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4
              sys.real_prefix: <missing>
              site.getsitepackages(): /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/lib/python3.10/site-packages
              site.getusersitepackages(): /homeless-shelter/.local/lib/python3.10/site-packages
              sys.path (site-packages): /nix/store/02s8g68zslfda3p5k7ig7g39n9days6d-python3.10-itsdangerous-2.1.2/lib/python3.10/site-packages
                                        /nix/store/0fqrcfq293smqibgsvpc64bx3w06kajk-python3.10-certifi-2021.10.08/lib/python3.10/site-packages
                                        /nix/store/1a523hcpsn408c929wknhphvpiylar7m-python3.10-urllib3-1.26.9/lib/python3.10/site-packages
                                        /nix/store/1db8bxz4gqv0p734byx077wwb321jvzx-python3.10-execnet-1.9.0/lib/python3.10/site-packages
                                        /nix/store/1imwnkppq3xk652hg935qcrvzyckpbd0-python3.10-debugpy-1.6.0/lib/python3.10/site-packages
                                        /nix/store/290wcsa216xx7cbnj3dk4fpz6bwzsn3z-python3.10-zope.event-4.5.0/lib/python3.10/site-packages
                                        /nix/store/2adc7j0xbrgh1ns23jw9qkawn4h8rhyn-python3.10-gevent-21.12.0/lib/python3.10/site-packages
                                        /nix/store/2iyp4a7gyhhhqpgl8v9lza4xz1vfchlc-python3.10-pytest-7.1.1/lib/python3.10/site-packages
                                        /nix/store/6s7ccwfbpqr9zr47igdz405lcqbyqs68-python3.10-pytest-forked-1.4.0/lib/python3.10/site-packages
                                        /nix/store/8np7csyq6hc7w77fmp4k82fh5klpd9p5-python3.10-click-8.1.3/lib/python3.10/site-packages
                                        /nix/store/952hm9j6bw4knwyd2bgallbzv4fb9ibl-python3.10-psutil-5.9.0/lib/python3.10/site-packages
                                        /nix/store/9csj503xyi8dxpk10sggcszaiifz0mkr-python3.10-charset-normalizer-2.0.12/lib/python3.10/site-packages
                                        /nix/store/9i0k6fxy5f94x8bzapxhgklxrfkr2zsi-python3.10-apipkg-2.1.0/lib/python3.10/site-packages
                                        /nix/store/a9v6q1279prpkwf74wg5sqpfjmrlxvj1-python3.10-requests-2.27.1/lib/python3.10/site-packages
                                        /nix/store/aqr23p2zmvzlv125jxm481jz56hh90ga-python3.10-Flask-2.1.2/lib/python3.10/site-packages
                                        /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/lib/python3.10/site-packages
                                        /nix/store/dnf4m47zb1spp00l33d4qkmga5mzsd3d-python3.10-typing-extensions-4.1.1/lib/python3.10/site-packages
                                        /nix/store/dz0kq6gx8f0xvxakbrxsq8aj8fiy56dr-python3.10-pyparsing-3.0.9/lib/python3.10/site-packages
                                        /nix/store/1a523hcpsn408c929wknhphvpiylar7m-python3.10-urllib3-1.26.9/lib/python3.10/site-packages
                                        /nix/store/1db8bxz4gqv0p734byx077wwb321jvzx-python3.10-execnet-1.9.0/lib/python3.10/site-packages
                                        /nix/store/1imwnkppq3xk652hg935qcrvzyckpbd0-python3.10-debugpy-1.6.0/lib/python3.10/site-packages
                                        /nix/store/290wcsa216xx7cbnj3dk4fpz6bwzsn3z-python3.10-zope.event-4.5.0/lib/python3.10/site-packages
                                        /nix/store/2adc7j0xbrgh1ns23jw9qkawn4h8rhyn-python3.10-gevent-21.12.0/lib/python3.10/site-packages
                                        /nix/store/2iyp4a7gyhhhqpgl8v9lza4xz1vfchlc-python3.10-pytest-7.1.1/lib/python3.10/site-packages
                                        /nix/store/6s7ccwfbpqr9zr47igdz405lcqbyqs68-python3.10-pytest-forked-1.4.0/lib/python3.10/site-packages
                                        /nix/store/8np7csyq6hc7w77fmp4k82fh5klpd9p5-python3.10-click-8.1.3/lib/python3.10/site-packages
                                        /nix/store/952hm9j6bw4knwyd2bgallbzv4fb9ibl-python3.10-psutil-5.9.0/lib/python3.10/site-packages
                                        /nix/store/9csj503xyi8dxpk10sggcszaiifz0mkr-python3.10-charset-normalizer-2.0.12/lib/python3.10/site-packages
                                        /nix/store/9i0k6fxy5f94x8bzapxhgklxrfkr2zsi-python3.10-apipkg-2.1.0/lib/python3.10/site-packages
                                        /nix/store/a9v6q1279prpkwf74wg5sqpfjmrlxvj1-python3.10-requests-2.27.1/lib/python3.10/site-packages
                                        /nix/store/aqr23p2zmvzlv125jxm481jz56hh90ga-python3.10-Flask-2.1.2/lib/python3.10/site-packages
                                        /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/lib/python3.10/site-packages
                                        /nix/store/dnf4m47zb1spp00l33d4qkmga5mzsd3d-python3.10-typing-extensions-4.1.1/lib/python3.10/site-packages
                                        /nix/store/dz0kq6gx8f0xvxakbrxsq8aj8fiy56dr-python3.10-pyparsing-3.0.9/lib/python3.10/site-packages
                                        /nix/store/f08yg4yvf8k0lkhv2lzm1zxz7wr917aq-python3.10-py-1.11.0/lib/python3.10/site-packages
                                        /nix/store/f69l64g1ygjdpaab36kbq047x2bgbynw-python3.10-tomli-2.0.1/lib/python3.10/site-packages
                                        /nix/store/fi56imky1jfrn13fjhqn02m4y28x28rq-python3.10-zope.interface-5.4.0/lib/python3.10/site-packages
                                        /nix/store/fj9a59x1649527109lfmxqfx3yap2g8v-python3.10-pytest-xdist-2.5.0/lib/python3.10/site-packages
                                        /nix/store/fsfg0dl228x9nyvxv6wqlp8b8q5r9zza-python3.10-iniconfig-1.1.1/lib/python3.10/site-packages
                                        /nix/store/gj7sj2j8lnyyc5s5qysf5cacq0zdls22-python3.10-asgiref-3.5.0/lib/python3.10/site-packages
                                        /nix/store/gqpgmszn07888dap3l04vp9f9ngf5fxf-python3.10-setuptools-61.2.0/lib/python3.10/site-packages
                                        /nix/store/hdzkvda4f5dy4i8avsn1s0vyn6yqy5ya-python3.10-pysocks-1.7.1/lib/python3.10/site-packages
                                        /nix/store/hwd3ifyc4jl4lz5n0la4pwhwgv6n71v8-python3.10-chardet-4.0.0/lib/python3.10/site-packages
                                        /nix/store/ibi20lcwfccirwqxrawxyfzyg9ci90gy-python3.10-sqlparse-0.4.2/lib/python3.10/site-packages
                                        /nix/store/iiwzpr9i1vnrplgbf3kgcqcd3imw4r40-python3.10-pluggy-1.0.0/lib/python3.10/site-packages
                                        /nix/store/j3swhxhn86hxz7bp508ck0qdx15j5p67-python3.10-pip-22.1.2/lib/python3.10/site-packages
                                        /nix/store/j45pwx6w87s654cc8dqyp0aqw2dy0wvn-python3.10-idna-3.3/lib/python3.10/site-packages
                                        /nix/store/jsjnkxcrifarbyn4d8s4xvs81jfha642-python3.10-babel-2.10.1/lib/python3.10/site-packages
                                        /nix/store/kr2d7pfq3nh0qxkfyhw31gkgbg0slc1p-python3.10-async-timeout-4.0.2/lib/python3.10/site-packages
                                        /nix/store/lgvd64fj2in2yfcs0znm4shgdyxjz264-python3.10-brotli-1.0.9/lib/python3.10/site-packages
                                        /nix/store/nydg06iywrxy31chb6a4y2pmlbncbcky-python3.10-werkzeug-2.1.2/lib/python3.10/site-packages
                                        /nix/store/p56n6rh60h7l8nld1kc7488bj0mlb5al-python3.10-greenlet-1.1.2/lib/python3.10/site-packages
                                        /nix/store/pbacklzrd27dxdc1bbd9dqhyhc451l8c-python3.10-python-dotenv-0.20.0/lib/python3.10/site-packages
                                        /nix/store/ph1bw0k725mw5jydr16rcdy75za0rc5x-python3.10-wheel-0.37.1/lib/python3.10/site-packages
                                        /nix/store/phmhqlm1wxnrxjciz6kc6jmvwlxccl0f-python3.10-pytest-timeout-2.1.0/lib/python3.10/site-packages
                                        /nix/store/raqh0pisrdhdym4011cwb4d2rxzsgdc3-python3.10-pytz-2022.1/lib/python3.10/site-packages
                                        /nix/store/rcfjy17gnlj1mpdd94c92j6fn85l3ls2-python3.10-cffi-1.15.0/lib/python3.10/site-packages
                                        /nix/store/sd4a28i8dhdrn6kn5z5kxj49xq6zl6az-python3.10-markupsafe-2.1.1/lib/python3.10/site-packages
                                        /nix/store/sfjc2y5q6x6wa042cpby7gq6m8i72iya-python3.10-packaging-21.3/lib/python3.10/site-packages
                                        /nix/store/vrynkbr5ygp2rn6cvk0wkiizvasj1nk9-python3.10-brotlicffi-1.0.9.2/lib/python3.10/site-packages
                                        /nix/store/z9gcv6v7iwck9kvpkqmr66s6mml0vjmj-python3.10-pycparser-2.21/lib/python3.10/site-packages
                                        /nix/store/zf6yzjwfk31g8mbpk4qhjg6czxfmkvzj-python3.10-django-3.2.14/lib/python3.10/site-packages
                                        /nix/store/zk6pkxffdh70qldlph1zmms46kdkqq3c-python3.10-attrs-21.4.0/lib/python3.10/site-packages
                                        /nix/store/zwxz54b9lh8hcsv0hza70a923f7n1dsp-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages
              sysconfig.get_path('stdlib'): /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/lib/python3.10
              sysconfig.get_path('platstdlib'): /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/lib/python3.10
              sysconfig.get_path('purelib'): /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/lib/python3.10/site-packages
              sysconfig.get_path('platlib'): /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/lib/python3.10/site-packages
              sysconfig.get_path('include'): /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/include/python3.10
              sysconfig.get_path('scripts'): /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/bin
              sysconfig.get_path('data'): /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4
              os.__file__: /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/lib/python3.10/os.py
              threading.__file__: /nix/store/cpi7n4xazgsx7ksmmr0y757jz6bx73d7-python3-3.10.4/lib/python3.10/threading.py
```
