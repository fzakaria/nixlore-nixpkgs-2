From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.cryptography*: pin at 2.9.2
Date: Sat, 08 Aug 2020 00:13:21 +0000
Message-ID: <94852.c670792376@nixpkgs.nixlore.dev>
In-Reply-To: <94852@nixpkgs.nixlore.dev>
References: <94852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94852#issuecomment-670792376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cryptography 3.0 supports Python 2.7, it's emitting a warning, but functions in full.

Yes, but it can be propagated as an exception, which in some cases causes failures:
```
running install tests
============================= test session starts ==============================
platform linux2 -- Python 2.7.18, pytest-4.6.9, py-1.8.1, pluggy-0.13.1
rootdir: /build/Werkzeug-1.0.1, inifile: setup.cfg, testpaths: tests
plugins: hypothesis-4.57.1, timeout-1.3.3
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/33hyw9va8v4ppi69wkkf19mq4m47in0x-python2.7-pytest-4.6.9/lib/python2.7/site-packages/_pytest/main.py", line 206, in wrap_session
INTERNALERROR>     session.exitstatus = doit(config, session) or 0
INTERNALERROR>   File "/nix/store/33hyw9va8v4ppi69wkkf19mq4m47in0x-python2.7-pytest-4.6.9/lib/python2.7/site-packages/_pytest/main.py", line 249, in _main
INTERNALERROR>     config.hook.pytest_collection(session=session)
INTERNALERROR>   File "/nix/store/z00g1s6yygamgm933lpfcfr5dps130d7-python2.7-pluggy-0.13.1/lib/python2.7/site-packages/pluggy/hooks.py", line 286, in __call__
INTERNALERROR>     return self._hookexec(self, self.get_hookimpls(), kwargs)
INTERNALERROR>   File "/nix/store/z00g1s6yygamgm933lpfcfr5dps130d7-python2.7-pluggy-0.13.1/lib/python2.7/site-packages/pluggy/manager.py", line 93, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook, methods, kwargs)
INTERNALERROR>   File "/nix/store/z00g1s6yygamgm933lpfcfr5dps130d7-python2.7-pluggy-0.13.1/lib/python2.7/site-packages/pluggy/manager.py", line 87, in <lambda>
INTERNALERROR>     firstresult=hook.spec.opts.get("firstresult") if hook.spec else False,
INTERNALERROR>   File "/nix/store/z00g1s6yygamgm933lpfcfr5dps130d7-python2.7-pluggy-0.13.1/lib/python2.7/site-packages/pluggy/callers.py", line 208, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/z00g1s6yygamgm933lpfcfr5dps130d7-python2.7-pluggy-0.13.1/lib/python2.7/site-packages/pluggy/callers.py", line 81, in get_result
INTERNALERROR>     _reraise(*ex)  # noqa
INTERNALERROR>   File "/nix/store/z00g1s6yygamgm933lpfcfr5dps130d7-python2.7-pluggy-0.13.1/lib/python2.7/site-packages/pluggy/callers.py", line 182, in _multicall
INTERNALERROR>     next(gen)  # first yield
INTERNALERROR>   File "/nix/store/33hyw9va8v4ppi69wkkf19mq4m47in0x-python2.7-pytest-4.6.9/lib/python2.7/site-packages/_pytest/warnings.py", line 151, in pytest_collection
INTERNALERROR>     config=config, ihook=config.hook, when="collect", item=None
INTERNALERROR>   File "/nix/store/hngp562dxvyj3pfvph1nyqnr03sswxy5-python-2.7.18/lib/python2.7/contextlib.py", line 17, in __enter__
INTERNALERROR>     return self.gen.next()
INTERNALERROR>   File "/nix/store/33hyw9va8v4ppi69wkkf19mq4m47in0x-python2.7-pytest-4.6.9/lib/python2.7/site-packages/_pytest/warnings.py", line 88, in catch_warnings_for_item
INTERNALERROR>     _setoption(warnings, arg)
INTERNALERROR>   File "/nix/store/33hyw9va8v4ppi69wkkf19mq4m47in0x-python2.7-pytest-4.6.9/lib/python2.7/site-packages/_pytest/warnings.py", line 27, in _setoption
INTERNALERROR>     category = wmod._getcategory(category)
INTERNALERROR>   File "/nix/store/hngp562dxvyj3pfvph1nyqnr03sswxy5-python-2.7.18/lib/python2.7/warnings.py", line 184, in _getcategory
INTERNALERROR>     m = __import__(module, None, None, [klass])
INTERNALERROR>   File "/nix/store/3s9ccfy0skm5j5np2m0w5hj1krriszsq-python2.7-requests-2.23.0/lib/python2.7/site-packages/requests/__init__.py", line 95, in <module>
INTERNALERROR>     from urllib3.contrib import pyopenssl
INTERNALERROR>   File "/nix/store/p755baihnv13nb7208w2al7lh040k040-python2.7-urllib3-1.25.9/lib/python2.7/site-packages/urllib3/contrib/pyopenssl.py", line 46, in <module>
INTERNALERROR>     import OpenSSL.SSL
INTERNALERROR>   File "/nix/store/9cxly8d1hgpbzi3di21y8x8gh6plr1bc-python2.7-pyOpenSSL-19.1.0/lib/python2.7/site-packages/OpenSSL/__init__.py", line 8, in <module>
INTERNALERROR>     from OpenSSL import crypto, SSL
INTERNALERROR>   File "/nix/store/9cxly8d1hgpbzi3di21y8x8gh6plr1bc-python2.7-pyOpenSSL-19.1.0/lib/python2.7/site-packages/OpenSSL/crypto.py", line 12, in <module>
INTERNALERROR>     from cryptography import x509
INTERNALERROR>   File "/nix/store/40xxakvwz3y67rblf981x0md38sgq41y-python2.7-cryptography-3.0/lib/python2.7/site-packages/cryptography/__init__.py", line 39, in <module>
INTERNALERROR>     CryptographyDeprecationWarning,
INTERNALERROR> CryptographyDeprecationWarning: Python 2 is no longer supported by the Python core team. Support for it is now deprecated in cryptography, and will be removed in a future release.

========================= no tests ran in 0.06 seconds =========================
builder for '/nix/store/3v99y8m56xmjch2yqk7rbsdach92jsd6-python2.7-Werkzeug-1.0.1.drv' failed with exit code 3
error: build of '/nix/store/3v99y8m56xmjch2yqk7rbsdach92jsd6-python2.7-Werkzeug-1.0.1.drv' on 'ssh://build' failed: builder for '/nix/store/3v99y8m56xmjch2yqk7rbsdach92jsd6-python2.7-Werkzeug-1.0.1.drv' failed with exit code 3
builder for '/nix/store/3v99y8m56xmjch2yqk7rbsdach92jsd6-python2.7-Werkzeug-1.0.1.drv' failed with exit code 1
error: build of '/nix/store/3v99y8m56xmjch2yqk7rbsdach92jsd6-python2.7-Werkzeug-1.0.1.drv' failed
```
