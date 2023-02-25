From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 11:22:25 +0000
Message-ID: <218182.c1445059508@nixpkgs.nixlore.dev>
In-Reply-To: <218182@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#issuecomment-1445059508
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if you roll this back what you had before the draftification and add
```
--prefix LD_LIBRARY_PATH : "$out/lib"
```
to the wrapper for the click binary, this might work. A real binary compiled via `gcc` would find its own `/lib` directory via the `rpath`s the cc wrapper inserts, but `click` is a Python script with no direct link to the solib.

Edit: Like so: https://github.com/OPNA2608/nixpkgs/commit/651f7f265a7ee64a7454b97a4c240aa3002198cd
