From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 21.1 -> 22.0
Date: Mon, 23 Nov 2020 23:55:39 +0000
Message-ID: <104403.c732493607@nixpkgs.nixlore.dev>
In-Reply-To: <104403@nixpkgs.nixlore.dev>
References: <104403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104403#issuecomment-732493607
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not 100% sure why, but if `apron` package is kept as is, frama-c will fail at startup with this:
> 
> ```
> [kernel] User Error: [findlib] package 'apron.octMPQ' not found (required by `frama-c-eva')
> ```
> 
> However, when changed to `apron.dev`, it starts fine and works.

If you look at https://github.com/NixOS/nixpkgs/commit/63aa105b1c1759029e229ea5d1fda08950956216, you will see that apron's outputs have been split. That means that there is now a specific output for the actual package (`bin`) and an output for the library (`dev`). In this case, you want the library, so you have to specify which output you want.
