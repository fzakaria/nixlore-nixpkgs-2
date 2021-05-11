From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update hardening settings
Date: Tue, 11 May 2021 17:17:40 +0000
Message-ID: <121222.c838855190@nixpkgs.nixlore.dev>
In-Reply-To: <121222@nixpkgs.nixlore.dev>
References: <121222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121222#issuecomment-838855190
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is IPC used here?
> [https://github.com/nginx/nginx/blob/master/src/os/unix/ngx_shmem.c#L83](https://github.com/nginx/nginx/blob/master/src/os/unix/ngx_shmem.c?rgh-link-date=2021-05-11T17%3A07%3A55Z#L83)

Only if we wanted to provide sysvinit support: https://github.com/nginx/nginx/blob/a64190933e06758d50eea926e6a55974645096fd/auto/unix#L834-L835

> and `pipe`
> [https://github.com/nginx/nginx/blob/master/src/event/ngx_event_pipe.c#L119](https://github.com/nginx/nginx/blob/master/src/event/ngx_event_pipe.c?rgh-link-date=2021-05-11T17%3A07%3A55Z#L119)

Only a comment, and this call here is dead code?

https://github.com/nginx/nginx/blob/a64190933e06758d50eea926e6a55974645096fd/src/os/unix/ngx_posix_init.c#L124
