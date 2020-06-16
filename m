From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] birdtray: fix qttranslations path
Date: Tue, 16 Jun 2020 08:42:35 +0000
Message-ID: <90585.c644624316@nixpkgs.nixlore.dev>
In-Reply-To: <90585@nixpkgs.nixlore.dev>
References: <90585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90585#issuecomment-644624316
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested on `20.09pre228622.029a5de0839 (Nightingale)`:

Without env: 
```
[nix-shell:~]$ birdtray 
Using Wayland-EGL
Segmentation fault (core dumped)
```

With:
```
[nix-shell:~]$ env LC_ALL=de birdtray
Using Wayland-EGL
Segmentation fault (core dumped)
```

This is what the log shows (run with option `-l`):
```
2020-06-16 10:33:31 Birdtray version 1.8.1 started 
2020-06-16 10:33:31 Failed to load translation for de_DE
```
The log shows the same message for any locale.

According to the issue I linked, this is the expected behavior without the patch.
