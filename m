From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs static libuv compilation error
Date: Tue, 06 Sep 2022 13:57:18 +0000
Message-ID: <189650.c1238189296@nixpkgs.nixlore.dev>
In-Reply-To: <189650@nixpkgs.nixlore.dev>
References: <189650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189650#issuecomment-1238189296
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems we get eval failure:
> 
> ```
> trying https://patch-diff.githubusercontent.com/raw/libuv/libuv/pull/3735.patch
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100  1575    0  1575    0     0  15658      0 --:--:-- --:--:-- --:--:-- 15750
> error: hash mismatch in fixed-output derivation '/nix/store/y7c544jsjj56zb7s1skiq9x11md84jyr-3735.patch.drv':
>          specified: sha256-VLE9JKIgzecacplLMTwlk2O8KCnVMXEAm+mZzXU5rG8=
>             got:    sha256-6XsjrseD8a+ny887EKOX0NmHocLMXGf2YL13vkNHUZ0=
> ```

That's odd, I just rechecked and got the `got` hash from above using:

```
$ nix-prefetch-url --type sha256 https://patch-diff.githubusercontent.com/raw/libuv/libuv/pull/3735.patch
path is '/nix/store/472n6crzk464clg8sv3mf3yz6l2dy6xz-3735.patch'
0vxc75swv6g9kc072cfm54lbqqwk4ly32jwrf8dfgk90l8j3vcal
```

I'm not sure why they are different.
