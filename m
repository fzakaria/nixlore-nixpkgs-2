From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinboard: init at 2.1.8
Date: Thu, 22 Oct 2020 17:09:17 +0000
Message-ID: <101400.c714634609@nixpkgs.nixlore.dev>
In-Reply-To: <101400@nixpkgs.nixlore.dev>
References: <101400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101400#issuecomment-714634609
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are disabled as they require an API key:
```
running install tests
============================= test session starts ==============================
platform darwin -- Python 3.8.6, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-python3.8-pinboard-2.1.8.drv-0/source
collected 2 items

test_pinboard.py FF                                                      [100%]

=================================== FAILURES ===================================
___________ TestPinboardAPIPropagation.test_add_tag_through_website ____________

self = <test_pinboard.TestPinboardAPIPropagation testMethod=test_add_tag_through_website>

    def setUp(self):
>       self.pinboard = Pinboard(os.environ['PINBOARD_API_TOKEN'])

test_pinboard.py:15:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = environ({'propagatedBuildInputs': '/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6', 'stdenv': '/nix/store/d...7531:0:0', 'PYTEST_CURRENT_TEST': 'test_pinboard.py::TestPinboardAPIPropagation::test_add_tag_through_website (call)'})
key = 'PINBOARD_API_TOKEN'

    def __getitem__(self, key):
        try:
            value = self._data[self.encodekey(key)]
        except KeyError:
            # raise KeyError with the original key value
>           raise KeyError(key) from None
E           KeyError: 'PINBOARD_API_TOKEN'

/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/os.py:675: KeyError
__________ TestPinboardAPIPropagation.test_remove_tag_through_website __________

self = <test_pinboard.TestPinboardAPIPropagation testMethod=test_remove_tag_through_website>

    def setUp(self):
>       self.pinboard = Pinboard(os.environ['PINBOARD_API_TOKEN'])

test_pinboard.py:15:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = environ({'propagatedBuildInputs': '/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6', 'stdenv': '/nix/store/d...1:0:0', 'PYTEST_CURRENT_TEST': 'test_pinboard.py::TestPinboardAPIPropagation::test_remove_tag_through_website (call)'})
key = 'PINBOARD_API_TOKEN'

    def __getitem__(self, key):
        try:
            value = self._data[self.encodekey(key)]
        except KeyError:
            # raise KeyError with the original key value
>           raise KeyError(key) from None
E           KeyError: 'PINBOARD_API_TOKEN'

/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/os.py:675: KeyError
=========================== short test summary info ============================
FAILED test_pinboard.py::TestPinboardAPIPropagation::test_add_tag_through_website
FAILED test_pinboard.py::TestPinboardAPIPropagation::test_remove_tag_through_website
============================== 2 failed in 0.29s ===============================
builder for '/nix/store/pf5sbl3w30mzhvygc9fgnfzs4lf1hv1m-python3.8-pinboard-2.1.8.drv' failed with exit code 1
error: build of '/nix/store/pf5sbl3w30mzhvygc9fgnfzs4lf1hv1m-python3.8-pinboard-2.1.8.drv' failed
```
