From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 12:59:19 +0000
Message-ID: <239389.c1625380887@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1625380887
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it also crashed with that weird PAM error before the getty conflict was added

It's not a PAM error, your log says PAM works just fine. `SDDM::Auth::HELPER_TTY_ERROR` suggests it's a problem with using the tty. I had a more comprehensive error in /var/log/sddm.log where it was saying the tty is already used by root (which is getty) or by me (when I was logged in getty).
