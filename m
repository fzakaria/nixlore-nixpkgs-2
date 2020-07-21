From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 20:58:32 +0000
Message-ID: <93568.rc458383718@nixpkgs.nixlore.dev>
In-Reply-To: <93568.rc458373735@nixpkgs.nixlore.dev>
References: <93568@nixpkgs.nixlore.dev> <93568.rc458373735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568#discussion_r458383718
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/relibc/default.nix b/pkgs/development/libraries/relibc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  meta = with stdenvNoCC.lib; {
> +    homepage = "https://gitlab.redox-os.org/redox-os/relibc";
> +    description = "C Library in Rust for Redox and Linux";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.aaronjanse ];
> +    platforms = platforms.redox;

Should I try conditionally compiling from source (`!stdenv.hostPlatform.isRedox`) for the Linux version? I think that might be good for a separate PR
