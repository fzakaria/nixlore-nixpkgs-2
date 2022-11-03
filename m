From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: h-raylib: Raylib bindings for Haskell
Date: Thu, 03 Nov 2022 23:24:30 +0000
Message-ID: <197407.c1302785068@nixpkgs.nixlore.dev>
In-Reply-To: <197407@nixpkgs.nixlore.dev>
References: <197407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197407#issuecomment-1302785068
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my testing this seems to work fine after applying #199423. However there are some warnings left:

```
[5 of 5] Compiling Raylib           ( src/Raylib.hs, dist/build/Raylib.p_o )

In file included from raylib/src/rglfw.c:87:0: error: 
raylib/src/external/glfw/src/posix_poll.c: In function ‘_glfwPollPOSIX’:

raylib/src/external/glfw/src/posix_poll.c:49:32: error:
     warning: implicit declaration of function ‘ppoll’; did you mean ‘poll’? [-Wimplicit-function-declaration]
       49 |             const int result = ppoll(fds, count, &ts, NULL);
          |                                ^~~~~
          |                                poll
   |
49 |             const int result = ppoll(fds, count, &ts, NULL);
   |                                ^

In file included from raylib/src/rglfw.c:87:0: error: 
raylib/src/external/glfw/src/posix_poll.c: In function ‘_glfwPollPOSIX’:

raylib/src/external/glfw/src/posix_poll.c:49:32: error:
     warning: implicit declaration of function ‘ppoll’; did you mean ‘poll’? [-Wimplicit-function-declaration]
       49 |             const int result = ppoll(fds, count, &ts, NULL);
          |                                ^~~~~
          |                                poll
   |
49 |             const int result = ppoll(fds, count, &ts, NULL);
   |                                ^

In file included from raylib/src/rglfw.c:87:0: error: 
raylib/src/external/glfw/src/posix_poll.c: In function ‘_glfwPollPOSIX’:

raylib/src/external/glfw/src/posix_poll.c:49:32: error:
     warning: implicit declaration of function ‘ppoll’; did you mean ‘poll’? [-Wimplicit-function-declaration]
       49 |             const int result = ppoll(fds, count, &ts, NULL);
          |                                ^~~~~
          |                                poll
   |
49 |             const int result = ppoll(fds, count, &ts, NULL);
   |                                ^
```
