From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libinput: Fix commands
Date: Wed, 08 Jul 2020 16:54:42 +0000
Message-ID: <92715.c655637413@nixpkgs.nixlore.dev>
In-Reply-To: <92715@nixpkgs.nixlore.dev>
References: <92715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92715#issuecomment-655637413
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it fails on aarch64:
```

=================================== FAILURES ===================================
________________ TestNameConversion.test_value_to_name_invalid _________________
self = <test_clib.TestNameConversion testMethod=test_value_to_name_invalid>
    def test_value_to_name_invalid(self):
        name = Libevdev.event_to_name(3, 0x37, 1000)
        self.assertIsNone(name)
        name = Libevdev.event_to_name(3, 0x37, -1)
>       self.assertIsNone(name)
E       AssertionError: 'MSC_MAX' is not None
test/test_clib.py:106: AssertionError
```
~~But no idea what `MSC_MAX` is supposed to be, do not see anything like that in the code:~~ **Edit:** did not notice the quotes.

https://gitlab.freedesktop.org/libevdev/python-libevdev/-/blob/0.9/test/test_clib.py#L102-108

**Edit:** opened https://gitlab.freedesktop.org/libevdev/python-libevdev/-/issues/9
