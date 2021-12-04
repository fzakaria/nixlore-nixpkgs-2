From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python wrapper bash script does quadratic string append
Date: Sat, 04 Dec 2021 02:47:55 +0000
Message-ID: <145131.c985953284@nixpkgs.nixlore.dev>
In-Reply-To: <145131@nixpkgs.nixlore.dev>
References: <145131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145131#issuecomment-985953284
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original implementation only cares about `$1`, so all the call sites which use `toPythonPath $out` or similar won't work with more than one path. This is probably a bug, right?

Given that, would you be OK with a solution like this one?

```
toPythonPath() {
    printf '%s/@sitePackages@' "$1"
    shift
    printf ':%s/@sitePackages@' "$@"
    printf '\n' # This line is technically unnecessary, and could be removed
}
```
