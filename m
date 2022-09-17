From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: init at 2.16.0
Date: Sat, 17 Sep 2022 13:20:40 +0000
Message-ID: <191560.c1250070662@nixpkgs.nixlore.dev>
In-Reply-To: <191560@nixpkgs.nixlore.dev>
References: <191560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191560#issuecomment-1250070662
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not work due to the embedded Python not functioning.

Good catch, try it now, I've added patchelf for embedded python binary.
Don't forget to cleanup `/tmp/go-embedded-python-kluctl-...` before trying again, otherwise cached copy will be used.

On Darwin embedded python binary works out of the box.

Another option is to use external python instead of embedded, but it's not so easy. I would prefer to avoid extra patching.
