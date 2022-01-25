From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: polling_condition should be able to wait for a condition
Date: Tue, 25 Jan 2022 12:36:54 +0000
Message-ID: <156700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156700
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `polling_condition` is generally used as follows

```py
@polling_condition
def some_condition():
     ...
     # Check some_condition

... # Wait until that same condition holds
with some_condition:
    ... # Do useful work
```

Would propose one of the following interfaces:

```py
@polling_condition
def some_condition():
     ...
     # Check some_condition

some_condition.wait()
with some_condition:
    ... # Do useful work
```

```py
@polling_condition
def some_condition():
     ...
     # Check some_condition

with some_condition(wait=True):
    ... # Do useful work
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156700
