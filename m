From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.rust: deprecate
Date: Tue, 25 Feb 2025 21:39:22 +0000
Message-ID: <230951.c2683357126@nixpkgs.nixlore.dev>
In-Reply-To: <230951@nixpkgs.nixlore.dev>
References: <230951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230951#issuecomment-2683357126
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into possibly removing this warning from my packages today. This warning is unfortunately not correct what you override rustPlatform then use the `rustPlatform.cargo{Setup,Build}Hook`. The hooks require you to provide cargo and rustc in your build inputs, but if you use the spliced in rustc and cargo they will just be whatever is in nixpkgs and not the overridden rustc and cargo.
