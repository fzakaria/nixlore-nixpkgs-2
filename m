From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.debugpy build error under aarch64-darwin
Date: Mon, 15 Aug 2022 14:58:32 +0000
Message-ID: <185289.c1215118662@nixpkgs.nixlore.dev>
In-Reply-To: <185289@nixpkgs.nixlore.dev>
References: <185289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185289#issuecomment-1215118662
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ah, you are linking x86_64 builds and those are indeed working, but I'm referring to aarch64_darwin.
>
> Oh oops! Yeah I only have an x86_64 mac to test on and Hydra uses a separate branch and jobset for aarch64: https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-unstable-aarch64-darwin.
>
> It looks like the failure started happening in the upgrade from 1.5.1 -> 1.6.0. I'm assuming something broke upstream? They don't officially support aarch64 platforms, the only reason why it works is because we remove the precompiled binaries and build them from source. I'm not exactly sure why aarch64-linux would be ok though, and not darwin.
>
> Does the package build if you try nixpkgs commit `5f6a4fb8a7974aacdacb0a11566b3a35376cca49` (the commit before v1.6.0)?
>
> ```
> nix-build https://github.com/NixOS/nixpkgs/archive/5f6a4fb8a7974aacdacb0a11566b3a35376cca49.tar.gz -A python3Packages.debugpy --check
> ```
Nope, it doesn't.
```
=================================== FAILURES ===================================
[31m[1m_________________________ tests/debugpy/test_django.py _________________________[0m
[gw0] darwin -- Python 3.9.10 /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/bin/python3.9
worker 'gw0' crashed while running 'tests/debugpy/test_django.py::test_django_breakpoint_multiproc[launch]'
=========================== short test summary info ============================
FAILED tests/debugpy/test_django.py::test_django_breakpoint_multiproc[launch]
[31m============ [31m[1m1 failed[0m, [32m767 passed[0m, [33m438 skipped[0m[31m in 99.02s (0:01:39)[0m[31m =============[0m
I+00.783: debugpy and pydevd logs will be under /private/tmp/nix-build-python3.9-debugpy-1.5.1.drv-0/source/tests/_logs/3.9-64

I+00.922: Test environment for tests-55985
          
          System paths:
              sys.prefix: /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10
              sys.base_prefix: /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10
              sys.real_prefix: <missing>
              site.getsitepackages(): /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/lib/python3.9/site-packages
              site.getusersitepackages(): /homeless-shelter/.local/lib/python3.9/site-packages
              sys.path (site-packages): /nix/store/02m9p4ijzy6v308qknz0wycf7wp9wq3j-python3.9-gevent-21.12.0/lib/python3.9/site-packages
                                        /nix/store/0kwi8y88aw9kgb9n9sshy1j5xa09dcm9-python3.9-Flask-2.0.2/lib/python3.9/site-packages
                                        /nix/store/0m2mfyx9w6gnpbivm91drix9jvc1sd02-python3.9-toml-0.10.2/lib/python3.9/site-packages
                                        /nix/store/0m4gy29p5wpwfzfka0k9cjjv6nq927zp-python3.9-wheel-0.37.1/lib/python3.9/site-packages
                                        /nix/store/12lgv6w7l9vhf1ni4kk6ndk571b7rvki-python3.9-pluggy-1.0.0/lib/python3.9/site-packages
                                        /nix/store/1wpa3xw1g6v5b4rmpl9mpxprwcy378fj-python3.9-pip-21.3.1/lib/python3.9/site-packages
                                        /nix/store/1zgp59c6l846iacif3fhqcahdfh4h384-python3.9-brotli-1.0.9/lib/python3.9/site-packages
                                        /nix/store/4dzwjhvmrksz16lk6r3sva2rdipjlsx4-python3.9-pytest-xdist-2.5.0/lib/python3.9/site-packages
                                        /nix/store/4w438n69fzf6rmc8rml3yfch4b0m6k6p-python3.9-brotlicffi-1.0.9.2/lib/python3.9/site-packages
                                        /nix/store/50hxhpbid5d4y6dnx3y3k4l03arkm7vr-python3.9-pytz-2021.3/lib/python3.9/site-packages
                                        /nix/store/6ph7j9msm2ld8kzgsq524x33nblajlxq-python3.9-markupsafe-2.0.1/lib/python3.9/site-packages
                                        /nix/store/7365rncchaqbfzbxqhmw8v9iz1f5kwri-python3.9-charset-normalizer-2.0.12/lib/python3.9/site-packages
                                        /nix/store/7da9cm5lphvh9lf9qfsra9wsd5jmf368-python3.9-apipkg-2.1.0/lib/python3.9/site-packages
                                        /nix/store/7m4gsib601ji6lq87565bfpxrwvvqaqm-python3.9-debugpy-1.5.1/lib/python3.9/site-packages
                                        /nix/store/7vb42kd6m7in6dqfqqmnqhhlllkkr63a-python3.9-certifi-2021.10.08/lib/python3.9/site-packages
                                        /nix/store/801bp1l7461lpcq0sw569savhz3zsb46-python3.9-greenlet-1.1.2/lib/python3.9/site-packages
                                        /nix/store/8maaksmmcyl2g7vza2vg7ca22vdzyb6j-python3.9-werkzeug-2.0.2/lib/python3.9/site-packages
                                        /nix/store/aw8y4amhlfa0qxk1r3340m1ag5ldaig3-python3.9-psutil-5.9.0/lib/python3.9/site-packages
                                        /nix/store/bvykvap3yv9m5la4yfin5f17gzpm7mv9-python3.9-pyparsing-3.0.6/lib/python3.9/site-packages
                                        /nix/store/c7i7ddy1xaw06pzqiwnp1b3pxrv77qp9-python3.9-pysocks-1.7.1/lib/python3.9/site-packages
                                        /nix/store/ch22klwjhm1yparjxh7ykpyz78pj6c60-python3.9-async-timeout-4.0.2/lib/python3.9/site-packages
                                        /nix/store/cq0iff42i4diglphsjrhpmh5kv0i6k3i-python3.9-asgiref-3.4.1/lib/python3.9/site-packages
                                        /nix/store/d1yzyf4kl671fi0i41s2s08kb83ixs24-python3.9-iniconfig-1.1.1/lib/python3.9/site-packages
                                        /nix/store/g4x4878ix95lvqw0gq5n4l1ga9j0kyc8-python3.9-attrs-21.4.0/lib/python3.9/site-packages
                                        /nix/store/gxys9k9w8gb5ylzsz76swnjirxky4y00-python3.9-packaging-21.3/lib/python3.9/site-packages
                                        /nix/store/hhk6piml789gyy6mdpgwr3y88pzhg0h3-python3.9-python-dotenv-0.19.2/lib/python3.9/site-packages
                                        /nix/store/hn14rnkzajmb70hsz4493dx80a6c7wd4-python3.9-cffi-1.15.0/lib/python3.9/site-packages
                                        /nix/store/i1syy3g1frrwv2bcad0mxxhhqf7qz2y6-python3.9-typing-extensions-4.0.1/lib/python3.9/site-packages
                                        /nix/store/i3kz74vr0n0mxm4nk3x94ph8g080jv47-python3.9-django-3.2.12/lib/python3.9/site-packages
                                        /nix/store/ikh0gccc4zc8fc9rh5w3cmk8za9wv2gx-python3.9-zope.interface-5.4.0/lib/python3.9/site-packages
                                        /nix/store/iycn7y3fr6dfl25gdg7kjnd4m1q17jpp-python3.9-Jinja2-3.0.3/lib/python3.9/site-packages
                                        /nix/store/j9snp1h9fpa4i5qvyb0rrfyrvszvbdym-python3.9-atomicwrites-1.4.0/lib/python3.9/site-packages
                                        /nix/store/jslv8y1jxixfb1zrcf72wlxb5c1lvimy-python3.9-six-1.16.0/lib/python3.9/site-packages
                                        /nix/store/k4jnv0kqcp9diqsqr224j69lbynwbrwg-python3.9-urllib3-1.26.8/lib/python3.9/site-packages
                                        /nix/store/l2920zwgri0nhr3d1982lpyl6325hb76-python3.9-more-itertools-8.12.0/lib/python3.9/site-packages
                                        /nix/store/lyi20a21bq4b44sdqy16sgkysyjqwmz8-python3.9-py-1.11.0/lib/python3.9/site-packages
                                        /nix/store/m28x8g4fbm5g8d3ck02v4678dfja4qvs-python3.9-itsdangerous-2.0.1/lib/python3.9/site-packages
                                        /nix/store/m34karvy3hsby41rg1016rgwjdmjiklv-python3.9-requests-2.27.1/lib/python3.9/site-packages
                                        /nix/store/mpbad2f182b71qcb4sdd2m0f1p1w5isf-python3.9-setuptools-57.2.0/lib/python3.9/site-packages
                                        /nix/store/mq15vnx91rm5vzdkf1qnixs5p9k5py2g-python3.9-pytest-6.2.5/lib/python3.9/site-packages
                                        /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/lib/python3.9/site-packages
                                        /nix/store/qm8kn7bs8pc24yzfb99gidd9h5lzq3ca-python3.9-idna-3.3/lib/python3.9/site-packages
                                        /nix/store/qswbgxick80v1w9d5z9lp4rl92v2a4sw-python3.9-pytest-forked-1.4.0/lib/python3.9/site-packages
                                        /nix/store/rjrnbn5wlnwk6i2i0al8xw929h637x44-python3.9-wcwidth-0.2.5/lib/python3.9/site-packages
                                        /nix/store/rl722yhnsgnaqz1q34m79j8a1y6rf6qh-python3.9-pytest-timeout-2.0.2/lib/python3.9/site-packages
                                        /nix/store/rycipkiidiqvxdd15vrlwvw0cpqq36l5-python3.9-chardet-4.0.0/lib/python3.9/site-packages
                                        /nix/store/sbn6xy3yl9v28dkx1782s1377jkl6k90-python3.9-click-8.0.3/lib/python3.9/site-packages
                                        /nix/store/sfa6445v15xs8vwxmkmh3ms2gpdaq4zm-python3.9-Babel-2.9.1/lib/python3.9/site-packages
                                        /nix/store/sg9fc1sxd4pwb6h3a3k04b9f6y5p6v49-python3.9-pycparser-2.21/lib/python3.9/site-packages
                                        /nix/store/w3q70grj2n7ry65hrh8lg4wkkg3ax7j9-python3.9-sqlparse-0.4.2/lib/python3.9/site-packages
                                        /nix/store/wpq9fzad3cjbj8vgw56z5y4mgpzrihw3-python3.9-zope.event-4.5.0/lib/python3.9/site-packages
                                        /nix/store/y3hxzhhsbb7dpwv7w0hsr4y1hfq0as8s-python3.9-execnet-1.9.0/lib/python3.9/site-packages
              sysconfig.get_path('stdlib'): /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/lib/python3.9
              sysconfig.get_path('platstdlib'): /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/lib/python3.9
              sysconfig.get_path('purelib'): /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/lib/python3.9/site-packages
              sysconfig.get_path('platlib'): /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/lib/python3.9/site-packages
              sysconfig.get_path('include'): /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/include/python3.9
              sysconfig.get_path('scripts'): /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/bin
              sysconfig.get_path('data'): /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10
              os.__file__: /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/lib/python3.9/os.py
              threading.__file__: /nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/lib/python3.9/threading.py
```
I'm not at my aarch64-darwin machine for a few days. Meaning I can't bisect any further now, but will do once I'm back.
