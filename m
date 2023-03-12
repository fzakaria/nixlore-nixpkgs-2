From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.24-unstable-2022-11-24 -> 1.24-unstable-2023-03-02
Date: Sun, 12 Mar 2023 02:23:08 +0000
Message-ID: <220741.c1465074076@nixpkgs.nixlore.dev>
In-Reply-To: <220741@nixpkgs.nixlore.dev>
References: <220741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220741#issuecomment-1465074076
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  if we merge both at once, we can get this in with no extra rebuilds without forcing it through staging.

OK.

> Well, the alternative is trying to apply just the required pahole patch, rather than doing a whole update. That's what we try to do for other things on stable, like security updates.

Hm, I see the libbpf 1.1 bump hasn't been backported to stable yet either; from the pahole git log that sounds just like "improvements" but I don't think anyone will have tested pahole 1.25(to be) + libbpf 1.0.1 so as far as I'm concerned I'd just upgrade both of these.
(even if yes libbpf has a bigger impact than pahole as it's also used directly by programs... At least it didn't break anything I'm aware of this time)

Honestly that ecosystem is a mess and my honest opinion is just I don't want to spend time on that, but the linux build system actually checks pahole version in places so if they add a new check for pahole >=1.25 backporting just a fix might be counter-productive as we'd also need to patch that check.
BTF build scripts also get backported to older kernels so ultimately I think it's much easier if things are standard; but anyway if you want to try I won't hold you back.

The better alternative if there's no hurry for 6.3-rc on stable branch would be to sort this kernel side, adding something in scripts/pahole-flags.sh if version <= 124 can probably fix the build.
I'll look into that a bit...
