From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Tue, 07 Sep 2021 17:17:38 +0000
Message-ID: <136214.c914483506@nixpkgs.nixlore.dev>
In-Reply-To: <136214@nixpkgs.nixlore.dev>
References: <136214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136214#issuecomment-914483506
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, got it passing on my machine with two tweaks:

1. Set `num_threads` to 1 (disable multithreading) in `awscrt`: https://github.com/awslabs/aws-crt-python/blob/df54d9529a2b645efaab865b02ee4c6b9faddd71/awscrt/io.py#L68
2. In `awscli2` `checkPhase`:
   ```
   export TMPDIR="/tmp"
   export HOME="$TMPDIR"
   ```
