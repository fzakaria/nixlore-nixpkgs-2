From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket 8.0 CS: Can't build executables
Date: Sun, 04 Apr 2021 01:05:35 +0000
Message-ID: <114993.c812951247@nixpkgs.nixlore.dev>
In-Reply-To: <114993@nixpkgs.nixlore.dev>
References: <114993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114993#issuecomment-812951247
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this while debugging https://github.com/racket/racket/blob/v8.0/racket/collects/compiler/find-exe.rkt#L28
`exe` equals to `/nix/store/gc91wvmdf62fkdgpr7pw36drhz62vz6y-racket-8.0/bin/racketcs` on my system which is not presented under `bin/` of racket derivation.
But I can not understand why it behaves like this at the moment.

UPD: Probably this is the root of the problem https://github.com/racket/racket/blob/v8.0/racket/collects/setup/variant.rkt#L27
`plain-variant` is `3m` on NixOS and `cs` in Racket docker container (`docker pull racket/racket:8.0-full`).
```console
user@nixos $ strings /nix/store/gc91wvmdf62fkdgpr7pw36drhz62vz6y-racket-8.0/bin/racket | grep bINARy
user@nixos $ strings /nix/store/gc91wvmdf62fkdgpr7pw36drhz62vz6y-racket-8.0/bin/.racket-wrapped | grep bINARy
bINARy tYPe:zis

user@docker $ strings /usr/bin/racket | grep bINARy
bINARy tYPe:zis
```
Here is a messy example script which could be used to reproduce and debug the problem https://gist.github.com/corpix/b43d3a23b4d2e5a73b5a33edf14f6905

And it's output on NixOS and in docker:
```console
user@nixos $ racket racket-cs-nixos-problem.rkt
(plain-variant f /nix/store/gc91wvmdf62fkdgpr7pw36drhz62vz6y-racket-8.0/bin/racket)
(exe /nix/store/gc91wvmdf62fkdgpr7pw36drhz62vz6y-racket-8.0/bin/racketcs (cross-system-type) unix mred? #f variant cs (get-cs-suffix) #f (force plain-variant) 3m (cross-installation?) #f (variant-suffix variant #f) cs)
find-exe: can't find Racket executable for variant cs
  context...:
   body of "/home/user/.../racket-cs-nixos-problem.rkt"

user@docker $ racket racket-cs-nixos-problem.rkt
(plain-variant f /usr/bin/racket)
(exe /usr/bin/racket (cross-system-type) unix mred? #f variant cs (get-cs-suffix) #f (force plain-variant) cs (cross-installation?) #f (variant-suffix variant #f) )
#<path:/usr/bin/racket>
```
Conclusion: Racket fails to correctly detect it's variant because it detects it by matching a string in it's own binary, it matches substring against a wrapper script in nixpkgs.
