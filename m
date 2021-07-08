From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tiger-/tightvnc depend on unfree font
Date: Thu, 08 Jul 2021 22:11:29 +0000
Message-ID: <126754.c876778589@nixpkgs.nixlore.dev>
In-Reply-To: <126754@nixpkgs.nixlore.dev>
References: <126754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126754#issuecomment-876778589
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tigervnc client works perfectly without any font paths baked in. I wonder if this is still required for the server or if it is an artifact from years ago that is no longer necessary? The fontPath-code is [11 years](https://github.com/NixOS/nixpkgs/blame/805e945e82cd7f21830436b11a504d6210ed83fa/pkgs/tools/admin/tigervnc/default.nix#L29) old.

As a workaround `tigervnc.override{fontDirectories=[];}` can be used where unfree is problematic.
