From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic: use fetchzip for everything
Date: Sat, 15 May 2021 10:55:35 +0000
Message-ID: <123010.c841639494@nixpkgs.nixlore.dev>
In-Reply-To: <123010@nixpkgs.nixlore.dev>
References: <123010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123010#issuecomment-841639494
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the hashes of your `test.nix`.

```
nix-build test.nix --check
checking outputs of '/nix/store/5b89ra6sl2wih65sbdwakwp8xx0bx989-source.drv'...
checking outputs of '/nix/store/vayl3g3ri1b07pc1jixm2vpjwj84didn-source.drv'...

trying https://android.googlesource.com/platform/bionic/+archive/00e8ce1142d8823b0d2fc8a98b40119b0f1f02cd.tar.gz

trying https://android.googlesource.com/kernel/common/+archive/48ffcbf0b9e7f0280bfb8c32c68da0aaf0fdfef6.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 6018k    0 6018k    0     0  2382k      0 --:--:--  0:00:02 --:--:-- 2382k
unpacking source archive /build/00e8ce1142d8823b0d2fc8a98b40119b0f1f02cd.tar.gz
100  166M    0  166M    0     0  3269k      0 --:--:--  0:00:52 --:--:-- 3435k
unpacking source archive /build/48ffcbf0b9e7f0280bfb8c32c68da0aaf0fdfef6.tar.gz
/nix/store/md870bmi589116igv8py89zw0nls98qk-source
/nix/store/pq5jz0zr6dvhq9c14nwn0mpjy32b38vk-source
```

Not sure what you are getting at with the binary cache, of course I can successfully download already built fixed output derivations…
