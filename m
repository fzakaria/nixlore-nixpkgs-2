From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l2loopback: Fix issue with buildEnv using bin output
Date: Fri, 20 Aug 2021 05:55:53 +0000
Message-ID: <134818.c902450872@nixpkgs.nixlore.dev>
In-Reply-To: <134818@nixpkgs.nixlore.dev>
References: <134818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134818#issuecomment-902450872
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first output (`.bin` or `.out` by convention) is mainly relevant when using the package attribute in the nix language itself (without selecting output like `.dev`), but when installing into environments (primarily `nix-env`) you often want a different choice.  And for cases like `buildInputs` there's other default behavior, as you typically want `.dev` (which propagates others).

From the very beginning there's been quite some [documentation](https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-installing-nixos); feel free to suggest improvements for that.
