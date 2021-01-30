From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: init at 2.2.0
Date: Sat, 30 Jan 2021 22:50:40 +0000
Message-ID: <111299.rc567330750@nixpkgs.nixlore.dev>
In-Reply-To: <111299.rc567265874@nixpkgs.nixlore.dev>
References: <111299@nixpkgs.nixlore.dev> <111299.rc567265874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111299#discussion_r567330750
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nikto/default.nix b/pkgs/tools/networking/nikto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/nikto \
> +      --prefix PERL5LIB : $PERL5LIB
> +  '';
> +
> +  meta = with stdenv.lib; {

The usage of `stdenv.lib` was [deprecated](https://github.com/NixOS/nixpkgs/issues/108938) recently.
