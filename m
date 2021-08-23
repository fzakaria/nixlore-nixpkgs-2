From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: fix cross compilation
Date: Mon, 23 Aug 2021 14:22:59 +0000
Message-ID: <135447.c903821117@nixpkgs.nixlore.dev>
In-Reply-To: <135447@nixpkgs.nixlore.dev>
References: <135447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135447#issuecomment-903821117
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For python packages, it seems like yes. I'm not sure why this package then relies on `six` when doing that but I just tried another python package that relies on `cffi` (brotlicffi) and it was fixed by moving it to propagatedNative... without introducing any new deps:
![image](https://user-images.githubusercontent.com/30902201/130463630-253121c9-21d2-48b8-b665-d636c78257ef.png)
