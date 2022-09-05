From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seqtk: init at 1.3
Date: Mon, 05 Sep 2022 01:04:50 +0000
Message-ID: <189674.rc962399359@nixpkgs.nixlore.dev>
In-Reply-To: <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
References: <189674@nixpkgs.nixlore.dev> <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189674#discussion_r962399359
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seqtk/default.nix b/pkgs/applications/science/biology/seqtk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Toolkit for processing sequences in FASTA/Q formats";
> +    license = licenses.mit;
> +    homepage = "https://github.com/lh3/seqtk";
> +    platforms = platforms.all;
> +    broken = stdenv.isDarwin && stdenv.isAarch64; #depends on isa-l which I could not build on darwin arch64 with clang

Given that `isa-l` is now broken, I believe this will be solved "transitively", obviating the need for this line.
