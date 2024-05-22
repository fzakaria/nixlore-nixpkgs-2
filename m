From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: 1.2.3 -> 1.2.5
Date: Wed, 22 May 2024 04:40:02 +0000
Message-ID: <229439.c2123852519@nixpkgs.nixlore.dev>
In-Reply-To: <229439@nixpkgs.nixlore.dev>
References: <229439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229439#issuecomment-2123852519
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I'll start a running list in this thread:

### Trying to build openmpi

* pkgs/os-specific/linux/libpsm2/default.nix does not build.
   It uses `drand48_data` which is a non-standard libc extension in GLIBC.
  ```
  ptl_ips/ips_proto_recv.c:895:37: error: storage size of ‘drand48_data’ isn’t known
  895 |                 struct drand48_data drand48_data;
  ```

### Trying to build libreoffice

* pkgs/development/libraries/CoinMP/default.nix
   It uses a reinterpreter_cast that causes failures as it's non compliant and musl disallows it.
