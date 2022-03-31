From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra's /nix/store appears to be in a bad state
Date: Thu, 31 Mar 2022 07:15:46 +0000
Message-ID: <166481.c1084187395@nixpkgs.nixlore.dev>
In-Reply-To: <166481@nixpkgs.nixlore.dev>
References: <166481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166481#issuecomment-1084187395
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually an *impurity bug* in pcre.

```
./configure: line 9843: /usr/bin/file: No such file or directory
./configure: line 9851: /usr/bin/file: No such file or directory
./configure: line 9859: /usr/bin/file: No such file or directory
```

Build output [here](https://logs.nix.ci/?attempt_id=eeeefd2c-7df3-4852-97e9-c2063960f67b&key=nixos%2Fnixpkgs.166484).  I don't use the sandbox on my machines (long story); that's why `configure` didn't encounter trouble on them.

Closing this, will reopen another bug to fix pcre.
