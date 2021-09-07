From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa doesn't cross-compile anymore
Date: Tue, 07 Sep 2021 16:43:26 +0000
Message-ID: <136926.c914461276@nixpkgs.nixlore.dev>
In-Reply-To: <136926@nixpkgs.nixlore.dev>
References: <136926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136926#issuecomment-914461276
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building an older version of mesa with llvm_12, and that seemed to work fine. However, it seems like it doesn't do anything with llvm, so this might have been a problem for longer already. The only difference is that it doesn't build at all now instead of ignoring that llvm cannot be found.

The commits I reverted to test this
```
8761186f0a69b8aa90a034d66386ae3eb21f3886
f5db95a96aef57c945d4741c2134104da1026b7d
364bb239ab417d7b06556812643e265fc5fe81fa
1b3ba289b2a03748d0a8b790c82b638b73a7dd01
b5a7a474d17a5a851c80a144fc4ea013079a4770
e23145b62ad582c954c6a43eb167147fe9882333
ecbe6c123f23aa72cb0ead618a8b2d3099a9b361
f885e987ef7bae172699ece3ef37c4473d88bd5a
afe09e41df7e59619340ccf1dfbab940adc1e3e3
012a33b0ded655184819e2270bd39e85c4d93cfd
70029711d476db16abd90ddb25bafe93942019b8
e56bed6bdb14416b37ed8557c70020a48a21e86f
```
So maybe the way to solve this is to disable building with llvm at all, or fixing it up properly so e.g. llvm-config-native is used. I don't know if it's still possible to build without llvm and what we miss in that case though.
