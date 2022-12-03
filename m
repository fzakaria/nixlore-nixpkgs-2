From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xk6: init at 0.6.1
Date: Sat, 03 Dec 2022 09:00:27 +0000
Message-ID: <163018.rc1038752170@nixpkgs.nixlore.dev>
In-Reply-To: <163018.patch.ae17257ea319@nixpkgs.nixlore.dev>
References: <163018@nixpkgs.nixlore.dev> <163018.patch.ae17257ea319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163018#discussion_r1038752170
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/k6/xk6.nix b/pkgs/development/tools/k6/xk6.nix
> @@ -0,0 +1,32 @@
> [...]
> +  subPackages = [ "./cmd/xk6" ];
> +
> +  vendorSha256 = null;
> +
> +  doCheck = false;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/xk6 --prefix PATH : ${lib.makeBinPath [ go ]}

while I support this change, I got called out in #202592 that "maybe a user wants to bring their own custom version of go"; feel free to leave this, as `xk6` may be non-functional without `go`, but fyi
