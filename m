From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: version in /etc/os-release is verbose
Date: Wed, 16 Mar 2022 18:22:58 +0000
Message-ID: <127654.c1069415409@nixpkgs.nixlore.dev>
In-Reply-To: <127654@nixpkgs.nixlore.dev>
References: <127654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127654#issuecomment-1069415409
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue was about `/etc/os-release` which is standardized cross-distro. Keeping the information in `nix-info` output seems perfectly fine.

Thanks a million for the reply! Yes, I understand that, but since `nix-info` is using that underlying information too, it is affected:

```
nix-info  -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.101, NixOS, 21.11 (Porcupine)`
 ...
```

And I'm not sure how to approach this. Propose a direct change to the `host os` behaviour (use `BUILD_ID` [instead of `VERSION`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/nix/info/info.sh#L87)), append the `BUILD_ID`, or introduce a new key?

Anyway, I'll open a PR and reference this issue, let's see how that goes :). Thanks.
