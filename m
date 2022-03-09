From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Wed, 09 Mar 2022 02:13:51 +0000
Message-ID: <153542.c1062484460@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#issuecomment-1062484460
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a build error:
```
❯ nix-build --option substituters "" \
-A cudatoolkit_11_0 \
-A cudatoolkit_11_1 \
-A cudatoolkit_11_2 \
-A cudatoolkit_11_3 \
-A cudatoolkit_11_4 \
-A cudatoolkit_11_5
...
trying https://mirrors.kernel.org/gentoo/distfiles/mime-types-9.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   369    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download mime-types-9 from any mirror
error: builder for '/nix/store/sxa6kjmihnlj4a2mp3iphhvkf9q5zavh-mime-types-9.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://mirrors.kernel.org/gentoo/distfiles/mime-types-9.tar.bz2
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   369    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download mime-types-9 from any mirror
       For full logs, run 'nix log /nix/store/sxa6kjmihnlj4a2mp3iphhvkf9q5zavh-mime-types-9.drv'.
...
```

Would you mind rebasing onto the latest master to see if that fixes it? Build failure doesn't seem to be your fault.
