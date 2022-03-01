From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Tue, 01 Mar 2022 22:09:47 +0000
Message-ID: <160782.c1055908398@nixpkgs.nixlore.dev>
In-Reply-To: <160782@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#issuecomment-1055908398
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lelongg Maybe there is some env variable that messes the build with `--impure`. Can you try to build it like this:
```
nix-shell -p nix --pure --run 'NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:Leixb/nixpkgs/rustdesk#rustdesk'
```
And run `./result/bin/rustdesk`
