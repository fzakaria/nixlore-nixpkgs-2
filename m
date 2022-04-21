From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Thu, 21 Apr 2022 23:23:21 +0000
Message-ID: <167994.c1105850853@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1105850853
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the idea was to use make use of `RUNPATH` in `${systemd}/bin/…` files. They include both `${cryptsetup}/lib` and `${systemd}/lib`, and affect `dlopen` behaviour inside libcryptsetup code (if loaded not with an absolute path, what this patch is proposing)
