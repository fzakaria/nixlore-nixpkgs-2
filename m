From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia_x11.settings is failing to build
Date: Thu, 15 Dec 2022 19:03:56 +0000
Message-ID: <206213.c1353571325@nixpkgs.nixlore.dev>
In-Reply-To: <206213@nixpkgs.nixlore.dev>
References: <206213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206213#issuecomment-1353571325
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, this one was wild.

My desktop has been behaving strangely for the last week: regularily corrupting my filesystems, crashing programs at random.

I realized this afternoon it was a hardware issue: a memory stick was faulty.

![Output of memcheck86 showing a memory stick is faulty](https://user-images.githubusercontent.com/1219785/207944677-4bf17bb9-d7dd-480f-8657-29c3ae6c5584.jpg)

I removed the faulty ram stick, things started to work again as expected.

While shuffling things around trying to fix this issue, I realized my nix store had some strange corruptions:

```
error: reading directory '/nix/store/REDACTED-source/pkgs/development/python-modules/flask-bcrypt': Bad message
```

I started to get suspicious about the store content, I decided to GC it. Aaaaand, after GC-ing it, I can't reproduce the issue anymore o0

I really don't understand what happened here… …fs corruption?

In any case: I can't reproduce the failure anymore. Closing the issue. Thanks for your investigations folks, I owe you one. Sorry for the noise!
