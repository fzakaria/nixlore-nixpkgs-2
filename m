From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Tue, 25 May 2021 22:19:04 +0000
Message-ID: <124372.c848307006@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-848307006
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for #124237:

1) Set your system to master (because fix is only available there - eventually will be available in unstable, but unconfirmed for now).
2) Activate it *once* using:
  `nixos-rebuild switch --option extra-sandbox-paths "/bin/sh=$(readlink -f $(which bash))"`

Try it. And report back.
