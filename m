From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: improve default settings
Date: Fri, 24 Feb 2023 09:11:17 +0000
Message-ID: <139988.c1443263797@nixpkgs.nixlore.dev>
In-Reply-To: <139988@nixpkgs.nixlore.dev>
References: <139988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139988#issuecomment-1443263797
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had to hunt down why less was still displaying raw control characters even though I had unset my usual `LESS=-iRFX`. Apparently this LESSKEYIN_SYSTEM was taking over.

So now, I have to unset LESSOPEN *and* LESSKEYIN_SYSTEM in my ~/.bashrc in order to disable the changed behavior to less that NixOS introduces.

Is it common to modify programs in this way? Or is it just less?
