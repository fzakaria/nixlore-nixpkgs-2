From: "iagocq" <iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Fri, 28 May 2021 22:04:50 +0000
Message-ID: <124372.c850697524@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-850697524
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tim-hilt you can either temporarily remove the file and create another one in place of it, with the same contents except for `sandbox-paths = ...`, or rebuild and switch with this command `nixos-rebuild switch --option extra-sandbox-paths "/bin/sh=$(readlink -f $(which bash))"` as pointed out by superherointj. Good luck!
