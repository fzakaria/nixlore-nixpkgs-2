From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 21 Jun 2022 19:27:17 +0000
Message-ID: <158486.c1162232958@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1162232958
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saw some Apptainer PR got merged, which is making their path to "unprivileged by default" a reality.

With https://github.com/apptainer/apptainer/pull/475 and https://github.com/apptainer/apptainer/pull/481, fully-unprivileged image build will be possible, which is a good news for Nix-based tool-chains.

With https://github.com/apptainer/apptainer/pull/495, `--without-suid` will be the default config option, and `--with-suid` will then be the way to opt in SUID support. Now I use `defaultToSuid` to tell the generic builder about the default configure option and `enableSuid` whether to enable SUID support.
