From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: 2020-07-14 -> 2021-03-15
Date: Fri, 19 Mar 2021 12:15:33 +0000
Message-ID: <116608.c802791924@nixpkgs.nixlore.dev>
In-Reply-To: <116608@nixpkgs.nixlore.dev>
References: <116608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116608#issuecomment-802791924
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not notice this as Vitalium appeared to work fine (aside from occasional crashes when switching between host and plugin windows, which I think is unrelated to the build process).

I've made some changes to the rpath in `postPatch`; the library now loads correctly. This seemed to be the easiest way to do it, but I'm not sure it's the correct way.

```
...
vitalium.so->dlopen("libfftw3f.so", 2)                           = 0xafe9a40
...
```
