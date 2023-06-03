From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: rename "enableSystemd" to "withSystemd"
Date: Sat, 03 Jun 2023 11:57:23 +0000
Message-ID: <234463.c1574892207@nixpkgs.nixlore.dev>
In-Reply-To: <234463@nixpkgs.nixlore.dev>
References: <234463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234463#issuecomment-1574892207
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should start with unifying on per-feature basis, because different features have different dominant convention. When we finish that part, overlay would be able to `enableFoo = true; supportBar = false`. I guess after that is done, we will apply the same reasoning -- what is more popular over features.

Support is preferred in some:

```
>> git grep enableX11|wc -l
68
>> git grep x11Support|wc -l
183
>> git grep enableDbus|wc -l
13
>> git grep dbusSupport|wc -l
31
```
but not in other:
```
>> git grep enableQt|wc -l
79
>> git grep qtSupport|wc -l
2

```

And some have no dominant convention at all (which will be probably the hardest part).

```
>> ./aux/popularity-contest.sh sdl
support sdl: 16
with sdl: 18
enable sdl: 17
```

Personally, I don't like `support` convention at all. Ideally, we would follow conventions of autoconf, where `enable` means optional feature that does not imply addition external dependency, and `with` means external dependency. But we are nowhere close to think about such things.
