From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl changes file name
Date: Sun, 01 Aug 2021 15:27:04 +0000
Message-ID: <93520.c890539613@nixpkgs.nixlore.dev>
In-Reply-To: <93520@nixpkgs.nixlore.dev>
References: <93520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93520#issuecomment-890539613
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplicity, I'd say.

Not creating a "useless" directory.  You can't have completely custom name directly under `/nix/store/`.

Also, if you put it into a directory, you can no longer use the plain hash you got e.g. from upstream website.  At least unless you split it into two derivations: keep the fixed-output download as is and add another wrapper that just copies the file into the desired location, but that's even more complication and expenses.
