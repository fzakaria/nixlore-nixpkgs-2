From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: .pc files should not contain /usr paths
Date: Sat, 22 Apr 2023 14:56:47 +0000
Message-ID: <224119.c1518679434@nixpkgs.nixlore.dev>
In-Reply-To: <224119@nixpkgs.nixlore.dev>
References: <224119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224119#issuecomment-1518679434
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Am I supposed to make a shell.nix

Yes, what I meant is that you can test pkg-config like so:
```
$ cat << EOF > pkg-config-shell.nix
with import ./. { };

mkShell {
  packages = [ pkg-config ];
  buildInputs = [ zlib ];
}
EOF
$ nix-shell pkg-config-shell.nix
$ pkg-config --list-all
$ pkg-config --cflags --libs zlib
```
