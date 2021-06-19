From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] lldpd: add patch for CVE-2020-27827
Date: Sat, 19 Jun 2021 13:48:32 +0000
Message-ID: <127053.c864408850@nixpkgs.nixlore.dev>
In-Reply-To: <127053@nixpkgs.nixlore.dev>
References: <127053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127053#issuecomment-864408850
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, agreed for the first patch - `port`/`chassis` only gets allocated in that function, the pointer to `port`/`chassis` doesn't leave the function until it's about to return and `p_descr`/`c_name`/`c_descr` are only assigned-to in-function. None of the intervening commits touch that function.

Looking at second patch now...
