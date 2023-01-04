From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.1 -> 5.2, readline: 8.1 -> 8.2
Date: Wed, 04 Jan 2023 01:09:11 +0000
Message-ID: <207083.c1370381708@nixpkgs.nixlore.dev>
In-Reply-To: <207083@nixpkgs.nixlore.dev>
References: <207083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207083#issuecomment-1370381708
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3.9-hypothesis> /nix/store/63dyk9irl7997cl4i9p1gxk9gr734abv-stdenv-linux/setup: line 129: pop_var_context: head of shell_variables not a function context`

can be reproduced by adding `fail` to a postCheck

https://mail.gnu.org/archive/html/bug-bash/2022-10/msg00075.html

> In this case, it doesn't indicate that anything is wrong. The shell has
flushed all the local variable contexts because it's going to exit due
to errexit being enabled. I'll make a change to suppress the message in
this instance.
https://mail.gnu.org/archive/html/bug-bash/2022-10/msg00078.html

so i guess it's only cosmetic

our failureHook is being run succesfully 
```
python3.9-hypothesis> /nix/store/63dyk9irl7997cl4i9p1gxk9gr734abv-stdenv-linux/setup: line 129: pop_var_context: head of shell_variables not a function context
python3.9-hypothesis> + exitHandler
python3.9-hypothesis> + exitCode=1
python3.9-hypothesis> + set +e
python3.9-hypothesis> + '[' -n '' ']'
python3.9-hypothesis> + ((  1 != 0  ))
python3.9-hypothesis> + runHook failureHook
```
