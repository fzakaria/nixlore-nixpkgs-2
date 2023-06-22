From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add some missing dependencies
Date: Thu, 22 Jun 2023 12:41:09 +0000
Message-ID: <238645.c1602568145@nixpkgs.nixlore.dev>
In-Reply-To: <238645@nixpkgs.nixlore.dev>
References: <238645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238645#issuecomment-1602568145
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found the issue! i've packaged prism with flite on fedora and it worked there, and the only difference i noticed was that flite currently builds against alsa in nixpkgs, while fedora builds against pulse. using the following repl commands and running prism again, flite was able to work :)

![image](https://github.com/NixOS/nixpkgs/assets/48872998/f20b4b6f-396a-4097-b71c-6342c0a1a2dc)

i've opened https://github.com/NixOS/nixpkgs/pull/239194 to create a new `flite-pulse` package, but if that doesn't get merged we could just use the overrides i made above
