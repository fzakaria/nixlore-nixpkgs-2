From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writeArgbashShellApplication
Date: Fri, 07 Jul 2023 01:11:47 +0000
Message-ID: <223144.c1624496880@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144#issuecomment-1624496880
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It have finally come to me why such implementation is so uncommon in Nixpkgs -- it uses IFD (import from derivation), which is not allowed here.

When *evaluating* this line

```nix
text = readFile "${argbashedText}";
```

Nix the interpreter tries to read the content of the file from path `argbashedText.outPath`, but that file does not exist then. With the "import from derivation" feature, Nix will *build* the derivation `argbashedText` first before it has the file to proceed with the evaluation.

The problem is, package building can be arbitrarily complex, which might even involve source file downloading, while evaluation is expected to be light and independent to package build.
