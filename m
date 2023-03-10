From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Module request: emptty
Date: Fri, 10 Mar 2023 14:52:04 +0000
Message-ID: <220022.c1463916817@nixpkgs.nixlore.dev>
In-Reply-To: <220022@nixpkgs.nixlore.dev>
References: <220022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220022#issuecomment-1463916817
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. If it recommends but not forces the use of logrotate, then you should make it optional and true by default. In the case, logrotate should appear among the imports.

2. It depends. How exactly it searches for per-user config files? It uses a command-line option? Or just does something like "hey, I found a ~/.config/emptty/conf.ini file, so I will read and load it!"?

   Usually those programs employ some hierarchical approach: 
- system-wide config files
- per-user config files
- env vars
- cmdline flags

  The lower ones override the higher ones.

  The NixOS modules are appropriate for the system-wide scope, whereas HM is for the per-user.

  So, you can concentrate on NixOS modules part.

3. The best approach is the immitation. Do it.
