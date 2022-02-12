From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server: fix build, use buildPythonApplication
Date: Sat, 12 Feb 2022 13:31:09 +0000
Message-ID: <159321.c1037226754@nixpkgs.nixlore.dev>
In-Reply-To: <159321@nixpkgs.nixlore.dev>
References: <159321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159321#issuecomment-1037226754
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64, `moto` fails its tests:

```
           raise EndpointConnectionError(endpoint_url=request.url, error=e)
E           botocore.exceptions.EndpointConnectionError: Could not connect to the endpoint URL: "https://sts.amazonaws.com/"

/nix/store/x9g2ip5f3wbbrjd4b4qlqm6nngq2x7pc-python3.9-botocore-1.23.35/lib/python3.9/site-packages/botocore/httpsession.py:414: EndpointConnectionError
```

```
=========================== short test summary info ============================
FAILED tests/test_stepfunctions/test_stepfunctions.py::test_state_machine_list_executions_with_filter
====== 1 failed, 3114 passed, 1 skipped, 35 warnings in 70.91s (0:01:10) =======
```
