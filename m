From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notify-py: fix tests
Date: Wed, 11 May 2022 23:15:48 +0000
Message-ID: <172622.c1124374939@nixpkgs.nixlore.dev>
In-Reply-To: <172622@nixpkgs.nixlore.dev>
References: <172622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172622#issuecomment-1124374939
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something new since I last ran the tests on my machine is it pops up a window with "run" or "quit" choices that hangs the tests until you choose one by clicking 😞 .

I'll see if I can suggest any improvements there.
```
============================= test session starts ==============================
platform darwin -- Python 3.9.12, pytest-7.1.1, pluggy-1.0.0
rootdir: /private/tmp/nix-build-python3.9-notify-py-0.3.3.drv-0/source
collecting ... ^Mcollected 20 items

tests/test_notification.py .F..................                          [100%]

=================================== FAILURES ===================================
_________________________ test_multiline_notification __________________________

    def test_multiline_notification():
        n = notifypy.Notify(enable_logging=True)
        n.message = """
    Lorem ipsum dolor sit amet, consectetur adipiscing elit,
    sed do eiusmod tempor incididunt ut labore et dolore magna
    aliqua. Ut enim ad minim veniam, quis nostrud exercitation
    ullamco laboris nisi ut aliquip ex ea commodo consequat.
    Duis aute irure dolor in reprehenderit in voluptate velit
    esse cillum dolore eu fugiat nulla pariatur.
    Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.
    """
>       assert n.send() == True
E       assert False == True
E        +  where False = <bound method Notify.send of <notifypy.notify.Notify object at 0x1070457f0>>()
E        +    where <bound method Notify.send of <notifypy.notify.Notify object at 0x1070457f0>> = <notifypy.notify.Notify object at 0x1070457f0>.send

tests/test_notification.py:26: AssertionError
----------------------------- Captured stderr call -----------------------------
2022-05-11 23:07:15.101 | INFO     | notifypy.notify:__init__:49 - Logging is enabled.
2022-05-11 23:07:15.106 | WARNING  | notifypy.os_notifiers.macos:send_notification:96 - Notification icon is not supported. Read the docs for more information.
/private/tmp/nix-build-python3.9-notify-py-0.3.3.drv-0/source/notifypy/os_notifiers/binaries/Notificator.app/Contents/Resources/Scripts/notificator: line 65: osascript: command not found
=========================== short test summary info ============================
FAILED tests/test_notification.py::test_multiline_notification - assert False...
======================== 1 failed, 19 passed in 38.14s =========================
```
