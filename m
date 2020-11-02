From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook broken on macOS
Date: Mon, 02 Nov 2020 08:24:08 +0000
Message-ID: <102044.c720317651@nixpkgs.nixlore.dev>
In-Reply-To: <102044@nixpkgs.nixlore.dev>
References: <102044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102044#issuecomment-720317651
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `patchelf` not part of the `stdenv` for Darwin? Could you run
> 
> ```
> $ nix-shell --pure -p --run patchelf
> ```

Yes, sure:

```
% nix-shell --pure -p --run patchelf
/private/var/folders/gy/ngbl8v6s24gb86kc6lbjg9rr0000gn/T/nix-shell-30699-0/rc: line 1: patchelf: command not found
```

Phew, I dont remember exactly what I tried (there was a lot of tinkering involved), but I DO remember putting:

``` 
echo "$file"
patchelf --print-interpreter "$file"
```

Just before 
```
 patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue
```
for debugging and it also said patchelf not found.

> This must have been broken for over a year then, when [c6d516d](https://github.com/NixOS/nixpkgs/commit/c6d516dfc49c1d84ef03605e0d2b8aa3ea8ae431) as part of #68513 was merged.

Hm, did I f*** something up?
