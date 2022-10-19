From: "taylor1791" <taylor1791@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-lambda: init at 0.11.2
Date: Wed, 19 Oct 2022 05:30:42 +0000
Message-ID: <196701.rc998957134@nixpkgs.nixlore.dev>
In-Reply-To: <196701.patch.4f9179c1f6d5@nixpkgs.nixlore.dev>
References: <196701@nixpkgs.nixlore.dev> <196701.patch.4f9179c1f6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196701#discussion_r998957134
X-GitHub-Login: taylor1791
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/cargo-lambda --prefix PATH : ${lib.makeBinPath [ cargo-watch ]}
> +  '';
> +
> +  checkFlags = [
> +    "--skip test_download_example"
> +    "--skip test_target_dir_from_env"

Both of these tests fail. The first accesses the network. Nix's build methodology violates the assumptions of the second.
