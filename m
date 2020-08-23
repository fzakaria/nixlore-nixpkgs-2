From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.8.2 -> 2.8.4
Date: Sun, 23 Aug 2020 16:51:51 +0000
Message-ID: <96033.r473026394@nixpkgs.nixlore.dev>
In-Reply-To: <96033@nixpkgs.nixlore.dev>
References: <96033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96033#pullrequestreview-473026394
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like python38 is failing:
```
https://github.com/NixOS/nixpkgs/pull/96033
3 packages failed to build:
buildbot buildbot-full buildbot-ui

17 packages built:
buildbot-worker python37Packages.buildbot python37Packages.buildbot-full python37Packages.buildbot-pkg python37Packages.buildbot-plugins.console-view python37Packages.buildbot-plugins.grid-view python37Packages.buildbot-plugins.waterfall-view python37Packages.buildbot-plugins.wsgi-dashboards python37Packages.buildbot-plugins.www python37Packages.buildbot-ui python37Packages.buildbot-worker python38Packages.buildbot-pkg python38Packages.buildbot-plugins.console-view python38Packages.buildbot-plugins.grid-view python38Packages.buildbot-plugins.waterfall-view python38Packages.buildbot-plugins.wsgi-dashboards python38Packages.buildbot-plugins.www
```
perhaps skip some of the integration tests?
```
[ERROR]
Traceback (most recent call last):
Failure: twisted.internet.defer.TimeoutError: <buildbot.test.integration.test_try_client.Schedulers testMethod=test_userpass_wait> (test_userpass_wait) still running at 5.0 secs

buildbot.test.integration.test_try_client.Schedulers.test_userpass_wait
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/gzm77ld3mxzkgrx7lhlnlscpwhkndphf-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/trial/util.py", line 276, in _runSequentially
    thing = yield d
  File "/nix/store/gzm77ld3mxzkgrx7lhlnlscpwhkndphf-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/internet/defer.py", line 1418, in _inlineCallbacks
    result = g.send(result)
  File "/build/buildbot-2.8.3/buildbot/test/util/integration.py", line 209, in dump
    raise self.failureException(dump.getvalue())
twisted.trial.unittest.FailTest: FAILED! dumping build db for debug
*** BUILD 1 *** ==> build successful (success)
    *** STEP worker_preparation *** ==> worker ready (success)
    *** STEP one *** ==> finished (success)
    *** STEP two *** ==> finished (success)


buildbot.test.integration.test_try_client.Schedulers.test_userpass_wait
===============================================================================
[ERROR]
Traceback (most recent call last):
Failure: twisted.trial.util.DirtyReactorAggregateError: Reactor was unclean.
DelayedCalls: (set twisted.internet.base.DelayedCall.debug = True to debug)
<DelayedCall 0x7fffdbf752b0 [1.0346012115478516s] called=0 cancelled=0 LoopingCall<3>(Schedulers.setUp.<locals>.<lambda>, *(), **{})()>

buildbot.test.integration.test_try_client.Schedulers.test_userpass_wait
===============================================================================
[ERROR]
Traceback (most recent call last):
Failure: twisted.trial.util.DirtyReactorAggregateError: Reactor was unclean.
Selectables:
<<class 'twisted.internet.tcp.Client'> to ('127.0.0.1', 38085) at 7fffdad4ff10>
<Broker #0 on 38085>

buildbot.test.integration.test_try_client.Schedulers.test_userpass_wait
-------------------------------------------------------------------------------
Ran 5776 tests in 84.409
```
