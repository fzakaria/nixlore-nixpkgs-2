From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: enable EFI variable reads at runtime
Date: Sun, 28 May 2023 10:59:47 +0000
Message-ID: <229027.c1566086134@nixpkgs.nixlore.dev>
In-Reply-To: <229027@nixpkgs.nixlore.dev>
References: <229027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229027#issuecomment-1566086134
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't typecheck, so the test driver doesn't build any more:

```
/nix/store/cra2ha45wcgr9d6dincmkp6dvcpfvqv7-test-driver/test_driver/efi.py:23: error:
Argument 1 to "EfiVariableAttributes" has incompatible type "bytes"; expected
"int"  [arg-type]
            self.attributes = EfiVariableAttributes(attributes)
                                                    ^~~~~~~~~~
/nix/store/cra2ha45wcgr9d6dincmkp6dvcpfvqv7-test-driver/test_driver/efi.py:25: error:
Function is missing a return type annotation  [no-untyped-def]
        def value_as_null_terminated_string(self, encoding: str = 'utf-16-...
        ^
```
