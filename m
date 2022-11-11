From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: 5.3.0 -> 5.3.1 & aggregate
Date: Fri, 11 Nov 2022 12:49:40 +0000
Message-ID: <198770.c1311661755@nixpkgs.nixlore.dev>
In-Reply-To: <198770@nixpkgs.nixlore.dev>
References: <198770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198770#issuecomment-1311661755
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rocfft` produces 3.6 GiB output.  That's too large, so Hydra.nixos.org always fails after finishing the costly build.  Unless you can improve this, I suggest adding `meta.hydraPlatforms = [];` so that this pointless build isn't repeated there every time without succeeding.
