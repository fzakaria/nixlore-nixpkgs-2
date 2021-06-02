From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Wed, 02 Jun 2021 13:32:42 +0000
Message-ID: <125372.c853031300@nixpkgs.nixlore.dev>
In-Reply-To: <125372@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#issuecomment-853031300
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I share these concerns, but I don't think we should block this work as improving debugging is crucial and exposing this as public makes sense (to me).

yes, debugging is crucial and i wouldn't make a big deal about finding the perfect implementation but in my naive mind it should be easy to define

```python
def interact(m: Machine) -> void:
  m.connect()
  telnet = telnetlib.Telnet()
  telnet.sock = m.shell  # type: ignore        
  telnet.interact()
```

on the path that results in the python repl and mention the function in the docs? if this is not possible for good reasons i turn in, but if it is possible, then it also seems cleaner to me.
