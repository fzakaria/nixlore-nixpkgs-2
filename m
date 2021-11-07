From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-tod: 1.90.7+git20210222+tod1 -> 1.94.1+tod1
Date: Sun, 07 Nov 2021 17:36:06 +0000
Message-ID: <144843.c962651072@nixpkgs.nixlore.dev>
In-Reply-To: <144843@nixpkgs.nixlore.dev>
References: <144843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144843#issuecomment-962651072
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On nixos x86_64 this appears to break `libfprint-2-tod1-vfs0090`:
> 
> ```
> builder for '/nix/store/4gf9dfjxnxxqlfhy57ychxzmck72m00r-libfprint-2-tod1-vfs0090-0.8.5.drv' failed with exit code 1; last 10 log lines:
>   ../vfs0090.c: In function 'reactivate_ssm':
>   ../vfs0090.c:2955:7: error: too many arguments to function 'fpi_ssm_next_state_delayed'
>    2955 |       fpi_ssm_next_state_delayed (ssm, 100, NULL);
>         |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
>   In file included from /nix/store/46wwwiw7vl62kkc2f7d3lfj9b5134zsn-libfprint-tod-1.94.1+tod1/include/libfprint-2/tod-1/drivers_api.h:33,
>                    from ../vfs0090.c:23:
>   /nix/store/46wwwiw7vl62kkc2f7d3lfj9b5134zsn-libfprint-tod-1.94.1+tod1/include/libfprint-2/tod-1/fpi-ssm.h:79:6: note: declared here
>      79 | void fpi_ssm_next_state_delayed (FpiSsm *machine,
>         |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
>   ninja: build stopped: subcommand failed.
> ```

Ah that's too bad. I guess we have to wait until a new version of https://gitlab.freedesktop.org/3v1n0/libfprint-tod-vfs0090 comes out that supports the new libfprint-tod library.
