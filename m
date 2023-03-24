From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Fri, 24 Mar 2023 17:05:04 +0000
Message-ID: <220515.rc1147853411@nixpkgs.nixlore.dev>
In-Reply-To: <220515.rc1132704624@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev> <220515.rc1132704624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#discussion_r1147853411
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/shavee/default.nix b/pkgs/applications/misc/shavee/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      libiconv
> +      linux-pam
> +      openssl
> +      openssl.dev
> +
> +  ];
> +
> +  buildPhase = ''

(sorry for the late response, I did not see this question)

This was not a deliberate change, I just based the file posted above on the output of `nix-init` (and not your initial revision). On linux, pam is an alias for linux-pam, so this should not matter at least until further platforms are added. 

shavee doesn't use libiconv (I think?) and zlib is also added by [default-rust-crate-overrides.nix](https://github.com/NixOS/nixpkgs/blob/b7496f96eb8f53eabfe0f2d70c9116cc9d43cb79/pkgs/build-support/rust/default-crate-overrides.nix#L68), so it could be dropped.
