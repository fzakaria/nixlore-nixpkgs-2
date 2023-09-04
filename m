From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.b2sdk: 1.19.0 -> 1.24.0; backblaze-b2: 3.7.0 -> 3.9.0
Date: Mon, 04 Sep 2023 16:03:00 +0000
Message-ID: <253275.c1705489230@nixpkgs.nixlore.dev>
In-Reply-To: <253275@nixpkgs.nixlore.dev>
References: <253275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253275#issuecomment-1705489230
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error Log on Linux
```
=================================== FAILURES ===================================
_________ TestSetLocaleContextManager.test_set_locale_context_manager __________
self = <test.unit.b2http.test_b2http.TestSetLocaleContextManager testMethod=test_set_locale_context_manager>
    def test_set_locale_context_manager(self):
        test_locale = locale.normalize(
            'C.utf8'
        )  # C.UTF-8 on Ubuntu 18.04 Bionic, C.utf8 on Ubuntu 22.04 Jammy
        other_locale = 'C'
    
        saved = locale.setlocale(locale.LC_ALL)
        if saved == test_locale:
            test_locale, other_locale = other_locale, test_locale
    
        locale.setlocale(locale.LC_ALL, other_locale)
>       with setlocale(test_locale):
test/unit/b2http/test_b2http.py:319: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/lib/python3.10/contextlib.py:135: in __enter__
    return next(self.gen)
b2sdk/b2http.py:69: in setlocale
    yield locale.setlocale(locale.LC_ALL, name)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
category = 6, locale = 'en_US.UTF-8'
    def setlocale(category, locale=None):
    
        """ Set the locale for the given category.  The locale can be
            a string, an iterable of two strings (language code and encoding),
            or None.
    
            Iterables are converted to strings using the locale aliasing
            engine.  Locale strings are passed directly to the C lib.
    
            category may be given as one of the LC_* values.
    
        """
        if locale and not isinstance(locale, _builtin_str):
            # convert to string
            locale = normalize(_build_localename(locale))
>       return _setlocale(category, locale)
E       locale.Error: unsupported locale setting
/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/lib/python3.10/locale.py:620: Error
```
