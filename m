From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raft-canonical is broken
Date: Fri, 29 Jul 2022 21:41:55 +0000
Message-ID: <183759.c1199964102@nixpkgs.nixlore.dev>
In-Reply-To: <183759@nixpkgs.nixlore.dev>
References: <183759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183759#issuecomment-1199964102
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, 13 is not errno, but a file descriptor. See strace output of the failing test:
```
socket(AF_INET, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, IPPROTO_IP) = 13
connect(13, {sa_family=AF_INET, sin_port=htons(41893), sin_addr=inet_addr("127.0.0.1")}, 16) = -1 EINPROGRESS (Operation now in progress)
epoll_ctl(5, EPOLL_CTL_ADD, 8, {events=EPOLLIN, data={u32=8, u64=8}}) = 0
epoll_ctl(5, EPOLL_CTL_ADD, 10, {events=EPOLLIN, data={u32=10, u64=10}}) = 0
epoll_ctl(5, EPOLL_CTL_ADD, 13, {events=EPOLLOUT, data={u32=13, u64=13}}) = 0
epoll_wait(5, [{events=EPOLLOUT, data={u32=13, u64=13}}], 1024, -1) = 1
getsockopt(13, SOL_SOCKET, SO_ERROR, [0], [4]) = 0
write(13, "\1\0\0\0\0\0\0\0\1\0\0\0\0\0\0\0\20\0\0\0\0\0\0\000127.0.0."..., 40) = 40
write(2, "Error", 5)                    = 5
write(2, ": ", 2)                       = 2
write(2, "test/integration/test_uv_tcp_con"..., 43) = 43
write(2, "assertion failed: status == resu"..., 52) = 52
``` 
This is likely caused by #181318. Reverting libuv to 1.44.1 results in a successful build. Looking at libuv changes, I guess that https://github.com/libuv/libuv/pull/3598 might be the reason. I'll file a bug upstream.
