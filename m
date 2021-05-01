From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rr: init at 0.1.3
Date: Sat, 01 May 2021 13:58:13 +0000
Message-ID: <121353.rc624513980@nixpkgs.nixlore.dev>
In-Reply-To: <121353.rc624486179@nixpkgs.nixlore.dev>
References: <121353@nixpkgs.nixlore.dev> <121353.rc624486179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121353#discussion_r624513980
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-rr/default.nix b/pkgs/development/tools/rust/cargo-rr/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/cargo-rr --prefix PATH : ${lib.makeBinPath [ rr ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Cargo subcommand \"rr\": a light wrapper around rr, the time-travelling debugger";
> +    homepage = "https://github.com/danielzfranklin/cargo-rr";
> +    license = with licenses; [ mit ];

It does. Inside Cargo.lock it mentions it is licensed under MIT. See:
https://github.com/danielzfranklin/cargo-rr/blob/3c62bfb98159ed96684b7bcadacacf944dd02e49/Cargo.toml#L7
