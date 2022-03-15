From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-containerregistry: init at 1.0.0
Date: Tue, 15 Mar 2022 15:30:14 +0000
Message-ID: <164249.c1068124870@nixpkgs.nixlore.dev>
In-Reply-To: <164249@nixpkgs.nixlore.dev>
References: <164249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164249#issuecomment-1068124870
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~i guess i would also need to package https://pypi.org/project/azure-devtools/ to get the tests working~~
changes to devtools have not been published since jan 2020.
```
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: azure.core azure.containerregistry
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ImportError while loading conftest '/build/azure-containerregistry-1.0.0/tests/conftest.py'.
       > tests/conftest.py:9: in <module>
       >     from testcase import load_registry
       > tests/testcase.py:22: in <module>
       >     from devtools_testutils import AzureTestCase, is_live
       > E   ModuleNotFoundError: No module named 'devtools_testutils'
```
i assume they do some relative imports for tests: https://github.com/Azure/azure-sdk-for-python/blob/main/sdk/containerregistry/azure-containerregistry/dev_requirements.txt
