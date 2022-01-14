From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.60.3 -> 0.61.2
Date: Fri, 14 Jan 2022 01:32:35 +0000
Message-ID: <154833.c1012669045@nixpkgs.nixlore.dev>
In-Reply-To: <154833@nixpkgs.nixlore.dev>
References: <154833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154833#issuecomment-1012669045
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

harfbuzz breaks when cross building docs:
```
harfbuzz-riscv64-unknown-linux-gnu>     t_args.append('--run=' + ' '.join(state.environment.get_exe_wrapper().get_command()))
harfbuzz-riscv64-unknown-linux-gnu> AttributeError: 'NoneType' object has no attribute 'get_command'
harfbuzz-riscv64-unknown-linux-gnu> docs/meson.build:50:6: ERROR: Unhandled python exception
harfbuzz-riscv64-unknown-linux-gnu>     This is a Meson bug and should be reported!
```
can be worked around by disabling docs when crossing.

This seems to be a meson bug in handling exe wrappers,strangely the related codes are not modified recently.
