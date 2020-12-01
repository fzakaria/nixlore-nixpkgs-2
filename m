From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-desktop 5.0.4: error finding yubikey
Date: Tue, 01 Dec 2020 22:29:28 +0000
Message-ID: <104940.c736861104@nixpkgs.nixlore.dev>
In-Reply-To: <104940@nixpkgs.nixlore.dev>
References: <104940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104940#issuecomment-736861104
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I solved it, and that took quite some time.

First of, I got it running with a stripped down `PATH` consisting only of yubioath-desktop's bin path, leaving the rest of the environment unchanged:

```bash
env PATH=/nix/store/glwqgxsx6cm7wsraia82b8n70vfqnjrn-yubioath-desktop-5.0.4/bin yubioath-desktop
```
Using the `LD_DEBUG` approach running with the original `PATH` vs. the stripped-down one, I found out that the stripped down / pure version references a file called *_ssl.cpython-38-x86_64-linux-gnu.so* from the python3 package. That was somehow not in the original PATH.

Turns out I had *python3Minimal* package in my home-manager configuration. Making home-manager install the *python3* package instead, yubioath-desktop finally works as expected.

Thank you for the useful help and advice, much appreciated! :1st_place_medal:
