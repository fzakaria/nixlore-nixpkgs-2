From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Sat, 24 Apr 2021 09:06:53 +0000
Message-ID: <120453.rc619632124@nixpkgs.nixlore.dev>
In-Reply-To: <120453.rc619527620@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev> <120453.rc619527620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#discussion_r619632124
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timeline/default.nix b/pkgs/applications/office/timeline/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      terminal = false;
> +      exec = "timeline";
> +      categories = "Office;Calendar;";
> +    })
> +  ];
> +
> +  dontBuild = true;
> +  doCheck = false;

Oh, i had the tests running with python 2, which lead to strange errors like

`ImportError: No module named builtins`

Now 159 tests fail because they need an X server.

```
running install tests
...........................E...E..............E...E...........E.....E.....E...E....E..............E...E...E.....E.........E.E.E..........E.....E..........E.......E.....................E..E.E............E.................E..E.....E....E..E...............................E....EE........E....EE...E......EE..............EE....E....................E...................E.......E.....E..................................E......................EE................E.............................E.E..E.......E.......EE..........E.....EE....E....E.....E......EE..........E...E.E.......E..........E...................E.........E.......E.EE................E.......E.......E....E...E.....EE........................E.E.E.....E..............EE....E..........E...E.E..E..........E................E.......E......E.E....E.................E..E.E..E...E.....EE.....E..E.........E....E..................E....E........................E.....................................E................EE......EE.......................................................................E.........................E......E..............E...E........E.E.E..........E.......E.....E........E................E.E.........E..............................E..........E..........E.........E...E................E..E............EE..E...........E...E.................E......E........E......E......E........E...E.................E.....E.E......E....................E..E.EE......E........
======================================================================

...
ERROR: test_can_uncheck_show_time (unit.wxgui.dialogs.changenowdate.controller.describe_change_now_date_dialog_controller)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/timeline-2.4.0/test/unit/wxgui/dialogs/changenowdate/controller.py", line 31, in setUp
    WxAppTestCase.setUp(self)
  File "/build/timeline-2.4.0/source/timelinelib/test/cases/wxapp.py", line 27, in setUp
    self.app = self.get_wxapp()
  File "/build/timeline-2.4.0/source/timelinelib/test/cases/unit.py", line 97, in get_wxapp
    return wx.App(False)
  File "/nix/store/aqfnca9v3r1ax6nar45q91zfm60iibyz-python3.8-wxPython-4.0.7.post2/lib/python3.8/site-packages/wx/core.py", line 2102, in __init__
    raise SystemExit(msg)
SystemExit: Unable to access the X Display, is $DISPLAY set properly?

----------------------------------------------------------------------
Ran 1431 tests in 4.814s

FAILED (errors=159)
```
not sure if nixos module tests are worth it. until now nobody cared about this program. i think it's quiet mature and popular, so maybe
