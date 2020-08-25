From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: 11.0.8+10 -> 11.0.8-ga
Date: Tue, 25 Aug 2020 17:05:56 +0000
Message-ID: <95123.c680153072@nixpkgs.nixlore.dev>
In-Reply-To: <95123@nixpkgs.nixlore.dev>
References: <95123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95123#issuecomment-680153072
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the source of the problem: The output path of openjdk11_headless is used in  a sed command in `pkgs/development/compilers/openjdk/openjfx/14.nix` line 99. But the new version contains a '+', which is not escaped and thus interpreted as a regular expression quantifier.
