From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: init at 0.9.10
Date: Tue, 15 Mar 2022 15:28:23 +0000
Message-ID: <163483.c1068122819@nixpkgs.nixlore.dev>
In-Reply-To: <163483@nixpkgs.nixlore.dev>
References: <163483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163483#issuecomment-1068122819
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@papojari I run it the following way (similar to how all cargo-based tools are supposed to be run: through the cargo main command but by having cargo-nextest in the path):
```
# in my nixpkgs checkout with this pr applied
nix-shell -I nixpkgs=. -p cargo-nextest
cd ../kannader # in my rust crate root folder
cargo nextest run
```

I've also updated the test skipping syntax, as it appears to be more present throughout nixpkgs :)
