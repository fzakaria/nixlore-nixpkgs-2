From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Tue, 25 May 2021 22:16:28 +0000
Message-ID: <124215.c848305838@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-848305838
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> install-info: Cannot allocate memory for gzip -d

To workaround this problem:
1) Set your system to master.
2) Activate it using it:
  `nixos-rebuild switch --option extra-sandbox-paths "/bin/sh=$(readlink -f $(which bash))"`

It works.
