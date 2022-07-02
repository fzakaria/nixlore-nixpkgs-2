From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Sat, 02 Jul 2022 11:39:13 +0000
Message-ID: <179314.c1172884203@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1172884203
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it just a coincidence that cmake internal curl's patching is broken on macos in staging? 

```
builder for '/nix/store/kwrjq3siah7s86g7i6hpd3xbyjzhax6l-cmake-boot-3.23.2.drv' failed with exit code 1; last 10 log lines:
  patching file Utilities/cmlibuv/CMakeLists.txt
  patching file Utilities/cmlibuv/src/unix/fsevents.c
  Hunk #3 succeeded at 913 (offset -7 lines).
  applying patch /nix/store/429hiilq3pr5z6cnbgs9jbyj1nw6qj2i-005-remove-systemconfiguration-dep.diff
  patching file Utilities/cmcurl/CMakeLists.txt
  Hunk #1 FAILED at 537.
  1 out of 1 hunk FAILED -- saving rejects to file Utilities/cmcurl/CMakeLists.txt.rej
  patching file Utilities/cmcurl/lib/curl_setup.h
  patching file Utilities/cmcurl/lib/hostip.c
  Hunk #2 succeeded at 657 (offset 8 lines).
```

Edit: yes #178206
