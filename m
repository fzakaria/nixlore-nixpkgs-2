From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsStatic` shouldn't imply musl.
Date: Sun, 16 Oct 2022 23:38:04 +0000
Message-ID: <196329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196329
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pkgsStatic` switches the libc from the default glibc to musl. But musl has its own pkgs overlay, that should compose with `pkgsStatic`. Currently it does not: https://github.com/NixOS/nixpkgs/issues/114510. 

See also https://github.com/NixOS/nixpkgs/pull/136549#issuecomment-1114160511:
> The fact `pkgsStatic` is using musl is an accident: glibc static build was broken at the time and musl was used instead. Ideally `pkgsStatic` should differ from `pkgs` in just having `-static` kind of flags.
> 
> Nowadays `glibc.static` is working and I was actually thinking about changing `pkgsStatic` back to using it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196329
