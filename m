From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcopenshell: 210410 -> 0.7.0a9
Date: Sun, 26 Mar 2023 04:10:58 +0000
Message-ID: <217656.c1483989446@nixpkgs.nixlore.dev>
In-Reply-To: <217656@nixpkgs.nixlore.dev>
References: <217656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217656#issuecomment-1483989446
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses a ridiculous amount of memory when building. What is going on? I had to kill it at 50GB. Specifically I got here:
```
building '/nix/store/jbq0w0r435jz5kgkijz1fslkn7jknnap-python3.10-ifcopenshell-0.7.0a7.drv'...
building '/nix/store/1z4bh24z9s6zzxmh6zpg2nxjbl2g6ns2-python3.11-ifcopenshell-0.7.0a7.drv'...
┏━ Dependency Graph:
┃    ┌─ ↓︎ ✔︎ libxml2-2.10.3
┃ ┌─ ⏵︎ python3.11-ifcopenshell-0.7.0a7 ⏱︎ 15m50s
┃ │  ┌─ ↓︎ ✔︎ cgal-5.5.1
┃ │  ├─ ↓︎ ✔︎ opencascade-occt-7.6.2
┃ │  ├─ ↓︎ ✔︎ mpfr-4.2.0
┃ │  ├─ ↓︎ ✔︎ opencollada-1.6.68
┃ │  ├─ ↓︎ ✔︎ swig-3.0.12
┃ │  ├─ ✔︎ source ⏱︎ 18s
┃ ├─ ⏵︎ python3.10-ifcopenshell-0.7.0a7 ⏱︎ 15m50s
┃ ⏳︎ review-shell
┣━━━ Builds           │ Downloads        │ Host
┃    ⏵︎ 2 │ ✔︎ 1 │      │     │     │      │ localhost
┃        │     │      │     │ ↓︎ 8 │      │ https://cache.nixos.org
┗━ ∑︎ ⏵︎ 2 │ ✔︎ 1 │ ⏳︎ 1 │ ↓︎ 0 │ ↓︎ 8 │ ⏳︎ 0 │ ⏱︎ 16m17s               ^C
```

Is it normal for this to be a memory hog?
