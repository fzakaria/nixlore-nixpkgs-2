From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tf-models-official: init at 2.4.0
Date: Thu, 24 Mar 2022 20:13:52 +0000
Message-ID: <126898.c1078145411@nixpkgs.nixlore.dev>
In-Reply-To: <126898@nixpkgs.nixlore.dev>
References: <126898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126898#issuecomment-1078145411
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped metadata and datasets as they were already packaged separately.

Update tensorflow-addons to 0.16.1, fails just the same as before.

```
Executing pipInstallPhase
/build/dist /build
Processing ./tensorflow-addons-0.16.1-py2.py3-none-any.whl
Requirement already satisfied: typeguard>=2.7 in /nix/store/sdrzm95p38faa4r88f2h24zisa68n2p3-python3.9-typeguard-2.13.3/lib/python3.9/site-packages (from tensorflow==addons) (2.13.3)
Installing collected packages: tensorflow
  Attempting uninstall: tensorflow
    Found existing installation: tensorflow 2.7.1
    Uninstalling tensorflow-2.7.1:
ERROR: Could not install packages due to an OSError: [Errno 13] Permission denied: '/nix/store/9yhw1ls4kgg6ba9y99cnsfvi68maayqf-python3.9-tensorflow-2.7.1/bin/estimator_ckpt_converter'
Consider using the `--user` option or check the permissions.
```

tf-models-official now requires two more tf deps which I haven't tried packaging yet. No point in that before getting tensorflow-addons to work.
