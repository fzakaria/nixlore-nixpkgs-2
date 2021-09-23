From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Thu, 23 Sep 2021 07:09:09 +0000
Message-ID: <138274.c925556308@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-925556308
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed the issue on Linux but we still have a Darwin-specific issue that appears when unpacking the tarball:

```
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
```

This is very likely related to the tests using Unicode file names introduced in https://github.com/coq/coq/pull/1041 and probably requires an alternative unpacking strategy. However, this is again something that we should have hit before and I don't understand why we didn't...
