From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.25.76 -> 1.27.38
Date: Sun, 18 Dec 2022 16:41:32 +0000
Message-ID: <205384.rc1051631236@nixpkgs.nixlore.dev>
In-Reply-To: <205384.patch.781c993a8ae7@nixpkgs.nixlore.dev>
References: <205384@nixpkgs.nixlore.dev> <205384.patch.781c993a8ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205384#discussion_r1051631236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -1,50 +1,57 @@
> [...]
> +  pythonImportsCheck = [
> +    "boto3"
> +  ];
>  
> -  meta = {
> +  disabledTestPaths = [
> +    # Integration tests require networking
> +    "tests/integration"

```suggestion
    "tests/integration"
    "tests/test_kinesis/test_kinesis.py"
    "tests/test_kinesis/test_kinesis_stream_consumers.py"
```
