From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicost: init at 1.1.15
Date: Tue, 20 Dec 2022 19:02:56 +0000
Message-ID: <165666.rc1053653826@nixpkgs.nixlore.dev>
In-Reply-To: <165666.rc846830083@nixpkgs.nixlore.dev>
References: <165666@nixpkgs.nixlore.dev> <165666.rc846830083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165666#discussion_r1053653826
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicost/default.nix b/pkgs/applications/science/electronics/kicost/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    XlsxWriter
> +    tqdm
> +    requests
> +    validators
> +    wxPython_4_1
> +    colorama
> +  ];
> +

In addition, the KiCost test suite fails when trying to spawn a dummy web server:

```
tests/test_kicost.py:295: in run_test
    server = subprocess.Popen(TESTDIR + '/dummy-web-server.py', stdout=fo, stderr=fe)
/nix/store/j652sgyb3137c19v5vy5ziaarw5k5bf6-python3-3.9.15/lib/python3.9/subprocess.py:951: in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
...
E               FileNotFoundError: [Errno 2] No such file or directory: '/build/kicost-1.1.15/tests/dummy-web-server.py'
```

Although test artifacts are missing in the source distribution (which would cause failure at a later stage), `dummy_web_server.py` is present at this location; so I suppose this error is caused by Nix build isolation. Any hints on how to work around this issue?
