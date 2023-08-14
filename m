From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 14 Aug 2023 16:29:50 +0000
Message-ID: <246115.rc1293705997@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1293677192@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1293677192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1293705997
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/src/main.rs b/pkgs/pkgs-lib/formats/libconfig/src/main.rs
> @@ -0,0 +1,261 @@
> [...]
> +            LibConfigValue::Bool(b) => b.to_string(),
> +            LibConfigValue::Int(i) => match i {
> +                LibConfigIntNumber::Oct(n) => format!("0{:o}", n),
> +                LibConfigIntNumber::Hex(n) => format!("0x{:x}", n),
> +                LibConfigIntNumber::Int(n) => n.to_string(),
> +            },
> +            LibConfigValue::Float(n) => n.to_string(),
> +            LibConfigValue::String(s) => format!("\"{}\"", s),

It does, but it was done in the parsing stage. I agree it's weird to put it there, I'll move it over here.
