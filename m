From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Tue, 13 Apr 2021 11:25:04 +0000
Message-ID: <95808.c818660792@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-818660792
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correction to the above, full command to reproduce the error is  
`git clone https://gitlab.com/evils/rust-glibc-test && cd rust-glibc-test && git checkout dd3f2bf8 && nix-shell --command 'rustup install stable && rustup default stable && rustup target add thumbv6m-none-eabi && cargo update && cargo clean && cargo build && exit'`

this still results in the error on nixos-unstable on x86_64  
however it does not result in a failure on aarch64

i'm currently using nixos-20.03 for my shell  
anyone know if there's hope of this error going away?
