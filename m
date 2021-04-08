From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deselect specific test case in specific file using pytestCheckHook
Date: Thu, 08 Apr 2021 00:45:25 +0000
Message-ID: <118770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118770
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

We currently offer `disabledTestPaths` and `disabledTests` for the pytestCheckHook.

This is a very convenient way to disable tests that aren't really working for us for one reason or another.

Now a new problem appeared for me in `home-assistant`. One of the components tries to connect out to the network in `test_form_cannot_connect`. Now normally you would go and

```
  disabledTests = [ "test_form_cannot_connect" ];
```

but there are over 50 test functions with that same name!

## Solution

Enter the `--deselect` commandline, which offers a more  granular option to disable test cases, down to a specific file containing the test. So what I currently do is

```
  pytestFlagsArray = [
    "--deselect tests/components/screenlogic/test_config_flow.py::test_form_cannot_connect"
  ];
```

## Question

Would it preferable to allow these kind of qualifiers in `disabledTests` and filter them based on whether they contain `::`, which cannot occur in function names, and pass them to `--ignore` and `--deselect` respectively?

Or would we rather want to have another dedicated list for that use case?

In general I think qualifying the file in which the test occurs might be the smart thing to do in most cases, to reduce ambiguity.

## Maintainers

@SuperSandro2000 @jonringer @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118770
