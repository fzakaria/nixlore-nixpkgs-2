From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.9.4 -> 1.10.0
Date: Sat, 12 Feb 2022 16:25:52 +0000
Message-ID: <159504.c1037284331@nixpkgs.nixlore.dev>
In-Reply-To: <159504@nixpkgs.nixlore.dev>
References: <159504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159504#issuecomment-1037284331
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks the tests of `libotr` on nixos:

```
  CC       client.o
client.c: In function 'ops_inject_msg':
client.c:151:8: warning: implicit declaration of function 'send' [-Wimplicit-function-declaration]
  151 |  ret = send(oinfo->sock, &msg, sizeof(msg), 0);
      |        ^~~~
client.c: In function 'recv_otr_msg':
client.c:553:8: warning: implicit declaration of function 'recv' [-Wimplicit-function-declaration]
  553 |  ret = recv(sock, &omsg, sizeof(omsg), 0);
      |        ^~~~
client.c: In function 'alice_thread':
client.c:624:16: warning: implicit declaration of function 'socket' [-Wimplicit-function-declaration]
  624 |  sock_to_bob = socket(PF_UNIX, SOCK_STREAM, 0);
      |                ^~~~~~
client.c:624:23: error: 'PF_UNIX' undeclared (first use in this function)
  624 |  sock_to_bob = socket(PF_UNIX, SOCK_STREAM, 0);
      |                       ^~~~~~~
...
...
```

though curiously not on macos. Feels like `libgcrypt` may have cut down on some of the imports its headers make and code which accidentally relied on that breaks.
