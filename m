From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Sat, 22 Oct 2022 09:39:57 +0000
Message-ID: <192086.c1287695593@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1287695593
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, let's say we go with patching the dynamic loader: how would you implement this?
I can think of something along these lines:

1. keep the binary in the original place (say, `/bin/hello`)
2. mark it as a "wrapped" somehow (`patchelf --add-needed is-wrapped.so /bin/hello` ?)
3. patch the dynamic loader to look for `is-wrapped.so` and act accordingly
4. start the wrapper (`/libexec/hello.sh`)
5. somehow avoid an infinite recursion by running `/bin/hello` without our patched loader
