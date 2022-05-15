From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uni: init at 2.5.1
Date: Sun, 15 May 2022 11:19:22 +0000
Message-ID: <172302.rc873152797@nixpkgs.nixlore.dev>
In-Reply-To: <172302.rc873060792@nixpkgs.nixlore.dev>
References: <172302@nixpkgs.nixlore.dev> <172302.rc873060792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172302#discussion_r873152797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/uni/default.nix b/pkgs/applications/misc/uni/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "uni";
> +    rev = "v${version}";
> +    sha256 = "kWiglMuJdcD7z2MDfz1MbItB8r9BJ7LUqfPfJa8QkLA=";
> +  };
> +
> +  vendorSha256 = "6HNFCUSJA6oduCx/SCUQQeCHGS7ohaWRunixdwMurBw=";
> +
> +  ldflags = [ "-X main.version=${version}" ];

> Is this documented somewhere that this should be added?

maybe IDK



> It's in the [ldflags example](https://nixos.org/manual/nixpkgs/stable/#sec-language-go) in the nixpkgs manual

You always want to look at the unstable doc or the one in nixpkgs. https://nixos.org/manual/nixpkgs/unstable/#sec-language-go

> it doesn't mention any requirement of these flags.

If you are building go binaries for production you always want to set those flags.



> I would also expect this to be stripped anyway in the `fixupPhase`?

It is not the exact same stripping. AFAIK also removes some extra symbols strip can't remove.
