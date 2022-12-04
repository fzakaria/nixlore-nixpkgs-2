From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: add www-react plugin
Date: Sun, 04 Dec 2022 21:31:13 +0000
Message-ID: <204520.c1336522359@nixpkgs.nixlore.dev>
In-Reply-To: <204520@nixpkgs.nixlore.dev>
References: <204520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204520#issuecomment-1336522359
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like a problem with autobahn, not buildbot itself:
```
Traceback (most recent call last):
  File "/nix/store/mabzmwj5r6m0irifijxyvqrqxshwhqba-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/trial/runner.py", line 616, in loadPackage
    module = modinfo.load()
  File "/nix/store/mabzmwj5r6m0irifijxyvqrqxshwhqba-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/python/modules.py", line 388, in load
    return self.pathEntry.pythonPath.moduleLoader(self.name)
  File "/nix/store/mabzmwj5r6m0irifijxyvqrqxshwhqba-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/python/reflect.py", line 297, in namedAny
    topLevelPackage = _importAndCheckStack(trialname)
  File "/nix/store/mabzmwj5r6m0irifijxyvqrqxshwhqba-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/python/reflect.py", line 238, in _importAndCheckStack
    return __import__(importName)
  File "/build/buildbot-3.6.1/buildbot/test/integration/test_virtual_builder.py", line 19, in <module>
    from buildbot.test.util.integration import RunMasterBase
  File "/build/buildbot-3.6.1/buildbot/test/util/integration.py", line 33, in <module>
    from buildbot.master import BuildMaster
  File "/build/buildbot-3.6.1/buildbot/master.py", line 55, in <module>
    from buildbot.www import service as wwwservice
  File "/build/buildbot-3.6.1/buildbot/www/service.py", line 46, in <module>
    from buildbot.www import ws
  File "/build/buildbot-3.6.1/buildbot/www/ws.py", line 19, in <module>
    from autobahn.twisted.resource import WebSocketResource
  File "/nix/store/p6ssdf941964ld5kcla0bxnhi44vy7vh-python3.10-autobahn-22.7.1/lib/python3.10/site-packages/autobahn/twisted/resource.py", line 36, in <module>
    from twisted.web.resource import NoResource
  File "/nix/store/mabzmwj5r6m0irifijxyvqrqxshwhqba-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/python/deprecate.py", line 471, in __getattribute__
    value = deprecatedAttribute.get()
  File "/nix/store/mabzmwj5r6m0irifijxyvqrqxshwhqba-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/python/deprecate.py", line 526, in get
    warn(message, DeprecationWarning, stacklevel=3)
builtins.DeprecationWarning: twisted.web.resource.NoResource was deprecated in Twisted 22.10.0: Use twisted.web.pages.notFound instead, which properly escapes HTML.
```
