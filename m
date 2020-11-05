From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 05 Nov 2020 17:49:51 +0000
Message-ID: <102306.c722536429@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-722536429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it will be possible to factorize the expressions for the python packages using the power of Nix

Totally possible but my nix is not good enough for that right now. I would have to fight with type errors a lot and with the error messages in nix 2 it is always a mystery what exactly is wrong.

> Maybe also the files should say that they are auto-generated so people are not starting to modify them directly.

Added.

> could you move all the changes done to apple sdk frameworks in a seperate PR?

I could totally do this but without the context of this PR the changes are not required and don't seem plausible. A reviewer would need to trust me that they are exactly required in this way and could not test if this is really the case. Right now it can be easily tested if my changes are correct or not by removing the change again and rebuilding pyobjc which then should throw an error.

> I would like to get them reviewed by darwin maintainers.

We need a darwin maintainer to review this anyway because this entire PR does not build on anything else.

> I added a lot of comments regarding moving stuff away from patching to pytestCheckHook under the assumption that pytest works with pyobjc, correct me here if I am wrong.

This project does not run with pytest. It complains about outdated types a lot and all tests fail. The custom code around ``python setup.py test`` does not allow test skipping.

some example output:
```
PyObjCTest/test_nswindow.py:13
/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-python3.8-pyobjc-framework-Cocoa-6.2.2.drv-0/pyobjc-framework-Cocoa-6.2.2/PyObjCTest/test_nswindow.py:13: PytestCollectionWarning: cannot collect test
class 'TestNSWindowHelper' because it has a __new__ constructor (from: PyObjCTest/test_nswindow.py)
class TestNSWindowHelper(AppKit.NSObject):
-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========================== short test summary info ============================
FAILED PyObjCTest/test_appcategories.py::TestAppKitCategories::testAnimationContext
FAILED PyObjCTest/test_appcategories.py::TestAppKitCategories::testSavedGraphicsState
FAILED PyObjCTest/test_apphelper.py::TestAppHelper::test_callAfter - TypeErro...
FAILED PyObjCTest/test_apphelper.py::TestAppHelper::test_callLater - TypeErro...
FAILED PyObjCTest/test_apphelper.py::TestAppHelper::test_endSheetMethod - Typ...
```

I created https://github.com/ronaldoussoren/pyobjc/issues/330 to ask if tests could be skipped but did not receive an answer yet.

> Well, just look at the original 28e7f55
> If I want modify that with something non-trivial, I don't need to work with esh templates because everything is expressed in Nix.

The idea behind that one is flawed because other python packages can directly import pyobjc or any number of the frameworks which is not possible with his approach and also all tests where skipped.
