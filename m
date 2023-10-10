From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add `extraConfig` option
Date: Tue, 10 Oct 2023 07:41:06 +0000
Message-ID: <259549.c1754595941@nixpkgs.nixlore.dev>
In-Reply-To: <259549@nixpkgs.nixlore.dev>
References: <259549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259549#issuecomment-1754595941
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about RFC42. I've usually seen `extraConfig`, but yes, I agree it's not the cleanest solution.
Would it be possible to generate this ini with your generator?
```ini
[main]
capslock = "layer(capslock)"

[capslock:C]
[capslock+shift]
h = left
```
I'm not sure if it will make `capslock:C` and `capslock+shift` together. Also, iiuc, the comparison of `main` and `capslock+shift` will not be sorted correctly. This would work if we have a section name like `foo` and `foo+bar`, but they don't always have a common prefix.

@rvaiya would it be hard to make the keyd independent of the ini ordering so that the composite layers don't have to always follow the regular layers?

In any case, I'm currently busy studying and will only have free time during winter break.
