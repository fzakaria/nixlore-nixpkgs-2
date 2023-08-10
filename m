From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc crashes because of -iframework option on macos
Date: Thu, 10 Aug 2023 17:47:00 +0000
Message-ID: <248206.c1673648549@nixpkgs.nixlore.dev>
In-Reply-To: <248206@nixpkgs.nixlore.dev>
References: <248206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248206#issuecomment-1673648549
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this comment 
https://github.com/NixOS/nixpkgs/blob/191539342a8ea9c3dba5b66972b3907abd099d28/pkgs/build-support/cc-wrapper/setup-hook.sh#L63C1-L65

```
# It's fine that any other cc-wrapper will redefine this. Bash functions close
# over no state, and there's no @-substitutions within, so any redefined
# function is guaranteed to be exactly the same.
```

so it would be more appropriate to put a filtering fix in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/cc-wrapper.sh

like https://github.com/NixOS/nixpkgs/blob/fac6214d8417547b0e514746c43cde327fd3e55c/pkgs/build-support/wrapper-common/utils.bash#L151-L171
