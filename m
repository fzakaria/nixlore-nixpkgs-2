From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.magic-wormhole: Fix tests
Date: Sat, 20 Aug 2022 16:31:18 +0000
Message-ID: <187578.c1221362051@nixpkgs.nixlore.dev>
In-Reply-To: <187578@nixpkgs.nixlore.dev>
References: <187578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187578#issuecomment-1221362051
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
____________________________ Wormholes.test_welcome ____________________________

self = <wormhole.test.test_wormhole.Wormholes testMethod=test_welcome>

    @inlineCallbacks
    def test_welcome(self):
        w1 = wormhole.create(APPID, self.relayurl, reactor)
        wel1 = yield w1.get_welcome()  # early: before connection established
        wel2 = yield w1.get_welcome()  # late: already received welcome
        self.assertEqual(wel1, wel2)
        self.assertIn("current_cli_version", wel1)
    
        # cause an error, so a later get_welcome will return the error
        w1.set_code("123-foo")
        w2 = wormhole.create(APPID, self.relayurl, reactor)
        w2.set_code("123-NOT")
        yield self.assertFailure(w1.get_verifier(), WrongPasswordError)
    
        yield self.assertFailure(w1.get_welcome(), WrongPasswordError)  # late
    
        yield self.assertFailure(w1.close(), WrongPasswordError)
>       yield self.assertFailure(w2.close(), WrongPasswordError)

src/wormhole/test/test_wormhole.py:508: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/iwfyzl01xlimlhpl6ss2c2sam7f6372j-python3.10-twisted-22.4.0/lib/python3.10/site-packages/twisted/internet/defer.py:857: in _runCallbacks
    current.result = callback(  # type: ignore[misc]
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

failure = <twisted.python.failure.Failure wormhole.errors.LonelyError: >

    def _eb(failure):
        if failure.check(*expectedFailures):
            return failure.value
        else:
            output = "\nExpected: {!r}\nGot:\n{}".format(
                expectedFailures, str(failure)
            )
>           raise self.failureException(output)
E           twisted.trial.unittest.FailTest: 
E           Expected: (<class 'wormhole.errors.WrongPasswordError'>,)
E           Got:
E           [Failure instance: Traceback (failure with no frames): <class 'wormhole.errors.LonelyError'>: 
E           ]

/nix/store/iwfyzl01xlimlhpl6ss2c2sam7f6372j-python3.10-twisted-22.4.0/lib/python3.10/site-packages/twisted/trial/_asynctest.py:76: FailTest
```
Happy on macos 10.15, and also ofborg apparently, :confused:
