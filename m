From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: wrap embedded linker
Date: Mon, 15 Nov 2021 17:00:54 +0000
Message-ID: <146162.c969114473@nixpkgs.nixlore.dev>
In-Reply-To: <146162@nixpkgs.nixlore.dev>
References: <146162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146162#issuecomment-969114473
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.  If anybody wants to test this (it would be great if someone could test this on darwin), this is what you should try:
```
echo 'int main() { return 42; }' >main.c
nix shell .#elan -c leanc +Kha/lean4:4.0.0-bundle-rc main.c
./a.out
```
