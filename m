From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Thu, 30 Sep 2021 18:33:09 +0000
Message-ID: <138274.c931565970@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-931565970
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg CI tests on darwin have finally run, and they have completed with a [failure](https://logs.nix.ci/?key=nixos/nixpkgs.138274&attempt_id=37812ad5-19fc-4b28-a51b-ac72882c9dd9). Meanwhile, the same tests ran in the GitHub Actions CI of the Coq Nix Toolbox and have completed [successfully](https://github.com/coq-community/coq-nix-toolbox/runs/3730072982?check_suite_focus=true).

Once again, building the same derivation was attempted in both cases:

```
/nix/store/sq9wmdfqyppqbhzfrhqv1sc7i03a8f1q-coq-8.14+rc1.drv
```

The failure in ofborg tests is deterministic, it is always:

```
trying https://github.com/coq/coq/archive/V8.14+rc1.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   117  100   117    0     0    609      0 --:--:-- --:--:-- --:--:--   609
100 8749k    0 8749k    0     0  5208k      0 --:--:--  0:00:01 --:--:-- 9053k
unpacking source archive /private/tmp/nix-build-source.drv-0/V8.14+rc1.zip
checkdir error:  cannot create coq-8.14-rc1/test-suite/misc/deps/+?+?
                 Illegal byte sequence
                 unable to process coq-8.14-rc1/test-suite/misc/deps/+?+?/.
checkdir error:  cannot create coq-8.14-rc1/test-suite/misc/deps/+?+?
                 Illegal byte sequence
                 unable to process coq-8.14-rc1/test-suite/misc/deps/+?+?/+?+?.v.
checkdir error:  cannot create coq-8.14-rc1/test-suite/misc/deps/+?+?
                 Illegal byte sequence
                 unable to process coq-8.14-rc1/test-suite/misc/deps/+?+?/+?+?.v.
do not know how to unpack source archive /private/tmp/nix-build-source.drv-0/V8.14+rc1.zip
builder for '/nix/store/p66rcxr6g0q9sn57spbgmn4qq7vsn95d-source.drv' failed with exit code 1
```

Similarly, the failure we were getting on Linux before fixing the build targets was also deterministic (and was not observed in the GitHub Actions CI of the Coq Nix Toolbox, despite the two buildings the same derivation).

I'm quite annoyed by this discrepancy, which is not supposed to happen with Nix. Could the explanation be that the two use a different version of Nix? The Coq Nix Toolbox CI uses Nix 2.3.15, but I don't know how to tell which version the ofborg CI uses.
