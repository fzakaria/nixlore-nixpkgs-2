From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddosify: init at 0.4.1
Date: Thu, 21 Oct 2021 23:21:10 +0000
Message-ID: <142469.rc734107995@nixpkgs.nixlore.dev>
In-Reply-To: <142469.rc733723154@nixpkgs.nixlore.dev>
References: <142469@nixpkgs.nixlore.dev> <142469.rc733723154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142469#discussion_r734107995
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ddosify/default.nix b/pkgs/development/tools/ddosify/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-z7jYnEZSHh/Omg5DMNFzuPhV1d8lZSy8I+8tM86O43s=";
> +  };
> +
> +  vendorSha256 = "sha256-VWWik7oovVJq0J/tj/2Mm5QtvRkJLtMROJhRC2JFZdw=";
> +
> +  # triggers a different set of tests that seems to be interactive and fail (no url target defined)

"Doh!" Moment!

I need to stop doing sleepy PRs.

Thanks @mkg20001, the problem was really installCheck (I forgot the "-" in the version") and reading the log quickly, I confused it with the last stages of testing.

Gonna push with in a few minutes...
