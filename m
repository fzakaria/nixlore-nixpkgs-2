From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.twisted: adopt, run tests
Date: Sat, 07 May 2022 14:45:30 +0000
Message-ID: <171890.c1120221846@nixpkgs.nixlore.dev>
In-Reply-To: <171890@nixpkgs.nixlore.dev>
References: <171890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171890#issuecomment-1120221846
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
[ERROR]
Traceback (most recent call last):
  File "/nix/store/sjviiy408rwiksarcjgivhqx8d94iky1-python3.9-twisted-22.4.0/lib/python3.9/site-packages/twisted/trial/runner.py", line 691, in loadByName
    return self.suiteFactory([self.findByName(name, recurse=recurse)])
  File "/nix/store/sjviiy408rwiksarcjgivhqx8d94iky1-python3.9-twisted-22.4.0/lib/python3.9/site-packages/twisted/trial/runner.py", line 451, in findByName
    obj = reflect.namedModule(searchName)
  File "/nix/store/sjviiy408rwiksarcjgivhqx8d94iky1-python3.9-twisted-22.4.0/lib/python3.9/site-packages/twisted/python/reflect.py", line 156, in namedModule
    topLevel = __import__(name)
  File "/nix/store/sjviiy408rwiksarcjgivhqx8d94iky1-python3.9-twisted-22.4.0/lib/python3.9/site-packages/twisted/internet/test/test_process.py", line 1091, in <module>
    PTYProcessTestsBuilder_EPollReactorTests.test_openFileDescriptors.skip = "invalid syntax"
builtins.NameError: name 'PTYProcessTestsBuilder_EPollReactorTests' is not defined

twisted.internet.test.test_process
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/sjviiy408rwiksarcjgivhqx8d94iky1-python3.9-twisted-22.4.0/lib/python3.9/site-packages/twisted/trial/runner.py", line 691, in loadByName
    return self.suiteFactory([self.findByName(name, recurse=recurse)])
  File "/nix/store/sjviiy408rwiksarcjgivhqx8d94iky1-python3.9-twisted-22.4.0/lib/python3.9/site-packages/twisted/trial/runner.py", line 451, in findByName
    obj = reflect.namedModule(searchName)
  File "/nix/store/sjviiy408rwiksarcjgivhqx8d94iky1-python3.9-twisted-22.4.0/lib/python3.9/site-packages/twisted/python/reflect.py", line 156, in namedModule
    topLevel = __import__(name)
  File "/nix/store/sjviiy408rwiksarcjgivhqx8d94iky1-python3.9-twisted-22.4.0/lib/python3.9/site-packages/twisted/internet/test/test_unix.py", line 1018, in <module>
    UNIXTestsBuilder_EPollReactorTests.test_sendFileDescriptorTriggersPauseProducing.skip = "sendFileDescriptor producer was not paused"
builtins.NameError: name 'UNIXTestsBuilder_EPollReactorTests' is not defined

twisted.internet.test.test_unix
-------------------------------------------------------------------------------
Ran 11156 tests in 85.458s

FAILED (skips=1633, errors=2, successes=9521)
```
