From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.15.0 -> 0.18.0
Date: Wed, 09 Nov 2022 12:11:09 +0000
Message-ID: <200150.c1308658940@nixpkgs.nixlore.dev>
In-Reply-To: <200150@nixpkgs.nixlore.dev>
References: <200150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200150#issuecomment-1308658940
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

testing this PR on x86_64 NixOS staging-next, patchelf 0.17.0 seems to break the D compiler ldc-1.30.0's ldc-bootstrap-1.25.0:

```
# /nix/store/vsfia56mzz3fnfsgj8gsaml5w0gmascc-ldc-bootstrap-1.25.0/bin/ldmd2
zsh: segmentation fault (core dumped)  /nix/store/vsfia56mzz3fnfsgj8gsaml5w0gmascc-ldc-bootstrap-1.25.0/bin/ldmd2
```

https://gist.github.com/ivan/5a8c1c135493380a87f488b9652b7d91 has the build failure and some journal output.

Changing ldc-bootstrap-1.25.0 to ldc-bootstrap-1.30.0 doesn't help.

I confirmed that reverting to patchelf 0.15.0 fixes the build, as I rebuilt everything again.

cc @Mic92
