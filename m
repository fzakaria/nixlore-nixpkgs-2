From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sagemaker: 2.24.5 -> 2.25.1
Date: Mon, 22 Feb 2021 01:47:21 +0000
Message-ID: <113955.c782983941@nixpkgs.nixlore.dev>
In-Reply-To: <113955@nixpkgs.nixlore.dev>
References: <113955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113955#issuecomment-782983941
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus have you tested it?

I tested the one executable and it fails:
```
[nix-shell:~/.cache/nixpkgs-review/pr-113955]$ ./results/python39Packages.sagemaker/bin/sagemaker-upgrade-v2 
pandas failed to import. Analytics features will be impaired or broken.
Traceback (most recent call last):
  File "/nix/store/x1s4anwvpc7ib5a7mr1rxiakphfbplzw-python3.9-sagemaker-2.25.1/bin/.sagemaker-upgrade-v2-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/x1s4anwvpc7ib5a7mr1rxiakphfbplzw-python3.9-sagemaker-2.25.1/lib/python3.9/site-packages/sagemaker/cli/compatibility/v2/sagemaker_upgrade_v2.py", line 79, in main
    _update_file(args.in_file, args.out_file)
  File "/nix/store/x1s4anwvpc7ib5a7mr1rxiakphfbplzw-python3.9-sagemaker-2.25.1/lib/python3.9/site-packages/sagemaker/cli/compatibility/v2/sagemaker_upgrade_v2.py", line 37, in _update_file
    input_file_ext = os.path.splitext(input_file)[1]
  File "/nix/store/8vdzy514gg2frvcxv3zdhx912cch6xd9-python3-3.9.1/lib/python3.9/posixpath.py", line 118, in splitext
    p = os.fspath(p)
TypeError: expected str, bytes or os.PathLike object, not NoneType
```
Since there seem to be not tests in pypi release, using this at least would be good:

`  pythonImportsCheck = [ "sagemaker" ];`

or could you use the github release und use the tests from it?
