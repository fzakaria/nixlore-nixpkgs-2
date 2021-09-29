From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: unpin frozendict
Date: Wed, 29 Sep 2021 23:42:56 +0000
Message-ID: <139816.c930625163@nixpkgs.nixlore.dev>
In-Reply-To: <139816@nixpkgs.nixlore.dev>
References: <139816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139816#issuecomment-930625163
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

tests.test_visibility.FilterEventsForServerTestCase.test_large_room
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/build/matrix-synapse-1.43.0/tests/rest/client/test_third_party_rules.py", line 157, in test_cannot_modify_event
    self.assertEqual(channel.code, 200, channel.result)
  File "/nix/store/cxddwy4pldkyvn09jhd9508jah02xhjr-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/trial/_synctest.py", line 424, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/i1m8r7mv8h47wr850cdsxksy22lv6gsz-python3-3.9.6/lib/python3.9/unittest/case.py", line 831, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/i1m8r7mv8h47wr850cdsxksy22lv6gsz-python3-3.9.6/lib/python3.9/unittest/case.py", line 824, in _baseAssertEqual
    raise self.failureException(msg)
twisted.trial.unittest.FailTest: 500 != 200 : {'version': b'1.1', 'code': b'500', 'reason': b'Internal Server Error', 'headers': [(b'Server', b'1'), (b'Date', b'Wed, 29 Sep 2021 23:40:43 GMT'), (b'Content-Type', b'application/json'), (b'Cache-Control', b'no-cache, no-store, must-revalidate'), (b'Access-Control-Allow-Origin', b'*'), (b'Access-Control-Allow-Methods', b'GET, HEAD, POST, PUT, DELETE, OPTIONS'), (b'Access-Control-Allow-Headers', b'X-Requested-With, Content-Type, Authorization, Date')], 'body': b'{"errcode":"M_UNKNOWN","error":"Internal server error"}', 'done': True}

tests.rest.client.test_third_party_rules.ThirdPartyRulesTestCase.test_cannot_modify_event
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/build/matrix-synapse-1.43.0/tests/rest/client/test_third_party_rules.py", line 118, in test_third_party_rules
    self.assertEquals(channel.result["code"], b"200", channel.result)
  File "/nix/store/cxddwy4pldkyvn09jhd9508jah02xhjr-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/trial/_synctest.py", line 424, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/i1m8r7mv8h47wr850cdsxksy22lv6gsz-python3-3.9.6/lib/python3.9/unittest/case.py", line 831, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/i1m8r7mv8h47wr850cdsxksy22lv6gsz-python3-3.9.6/lib/python3.9/unittest/case.py", line 824, in _baseAssertEqual
    raise self.failureException(msg)
twisted.trial.unittest.FailTest: b'500' != b'200' : {'version': b'1.1', 'code': b'500', 'reason': b'Internal Server Error', 'headers': [(b'Server', b'1'), (b'Date', b'Wed, 29 Sep 2021 23:40:44 GMT'), (b'Content-Type', b'application/json'), (b'Cache-Control', b'no-cache, no-store, must-revalidate'), (b'Access-Control-Allow-Origin', b'*'), (b'Access-Control-Allow-Methods', b'GET, HEAD, POST, PUT, DELETE, OPTIONS'), (b'Access-Control-Allow-Headers', b'X-Requested-With, Content-Type, Authorization, Date')], 'body': b'{"errcode":"M_UNKNOWN","error":"Internal server error"}', 'done': True}

tests.rest.client.test_third_party_rules.ThirdPartyRulesTestCase.test_third_party_rules
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/build/matrix-synapse-1.43.0/tests/unittest.py", line 75, in new
    return code(orig, *args, **kwargs)
  File "/build/matrix-synapse-1.43.0/tests/unittest.py", line 122, in setUp
    return orig()
  File "/build/matrix-synapse-1.43.0/tests/unittest.py", line 300, in setUp
    self.prepare(self.reactor, self.clock, self.hs)
  File "/build/matrix-synapse-1.43.0/tests/rest/client/test_relations.py", line 52, in prepare
    self.room = self.helper.create_room_as(self.user_id, tok=self.user_token)
  File "/build/matrix-synapse-1.43.0/tests/rest/client/utils.py", line 96, in create_room_as
    assert channel.result["code"] == b"%d" % expect_code, channel.result
builtins.AssertionError: {'version': b'1.1', 'code': b'500', 'reason': b'Internal Server Error', 'headers': [(b'Server', b'1'), (b'Date', b'Wed, 29 Sep 2021 23:40:40 GMT'), (b'Content-Type', b'application/json'), (b'Cache-Control', b'no-cache, no-store, must-revalidate'), (b'Access-Control-Allow-Origin', b'*'), (b'Access-Control-Allow-Methods', b'GET, HEAD, POST, PUT, DELETE, OPTIONS'), (b'Access-Control-Allow-Headers', b'X-Requested-With, Content-Type, Authorization, Date')], 'body': b'{"errcode":"M_UNKNOWN","error":"Internal server error"}', 'done': True}
```
