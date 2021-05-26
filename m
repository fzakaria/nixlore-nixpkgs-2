From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.wee-slack: 2.7.0 -> 2.8.0
Date: Wed, 26 May 2021 16:34:22 +0000
Message-ID: <124446.r669265424@nixpkgs.nixlore.dev>
In-Reply-To: <124446@nixpkgs.nixlore.dev>
References: <124446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124446#pullrequestreview-669265424
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR.

After trying applying your changes, `wee-slack` could not be loaded any longer. Due to the stack trace, the `six` module is missing which you have removed within the `patches` thingy.
```
18:30 python: loading script "/nix/store/dxzx1vyq4dzq61pdi9b6f5zm9zs0ghqb-wee-slack-2.8.0/share/wee_slack.py"
18:30 python: stdout/stderr (?): Traceback (most recent call last):
18:30 python: stdout/stderr (?):   File "/nix/store/dxzx1vyq4dzq61pdi9b6f5zm9zs0ghqb-wee-slack-2.8.0/share/wee_slack.py", line 36, in <module>
18:30 python: stdout/stderr (?):     from websocket import (  # noqa: E402
18:30 python: stdout/stderr (?):   File "/nix/store/4xxnwqgakzjvnm38443bbyp13krq9wwp-wee-slack-env/lib/python3.8/site-packages/websocket/__init__.py", line 21, in <module>
18:30 python: stdout/stderr (?):     from ._abnf import *
18:30 python: stdout/stderr (?):   File "/nix/store/4xxnwqgakzjvnm38443bbyp13krq9wwp-wee-slack-env/lib/python3.8/site-packages/websocket/_abnf.py", line 29, in <module>
18:30 python: stdout/stderr (?):     import six
18:30 python: stdout/stderr (?): ModuleNotFoundError: No module named 'six'
18:30 =!= python: unable to parse file "/nix/store/dxzx1vyq4dzq61pdi9b6f5zm9zs0ghqb-wee-slack-2.8.0/share/wee_slack.py"
```
