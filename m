From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [denydeps] Add `nativeBuildInputs` to `disallowedRequisites` or `disallowedReferences` by default
Date: Fri, 13 May 2022 22:06:44 +0000
Message-ID: <132637.c1126543634@nixpkgs.nixlore.dev>
In-Reply-To: <132637@nixpkgs.nixlore.dev>
References: <132637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132637#issuecomment-1126543634
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/manual/nix/stable/release-notes/rl-2.2.html?highlight=disallowedRequisites#release-22-2019-01-11

with structuredAttrs it will be possible to disallow/allow requisites per output https://nixos.org/manual/nix/stable/release-notes/rl-2.2.html?highlight=disallowedRequisites#release-22-2019-01-11

```nix
outputChecks."out" = {
  # The closure of 'out' must not be larger than 256 MiB.
  maxClosureSize = 256 * 1024 * 1024;

  # It must not refer to C compiler or to the 'dev' output.
  disallowedRequisites = [ stdenv.cc "dev" ];
};
```
