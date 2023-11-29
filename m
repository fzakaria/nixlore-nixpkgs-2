From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maid: init at 0.10
Date: Wed, 29 Nov 2023 09:59:49 +0000
Message-ID: <254337.rc1409039761@nixpkgs.nixlore.dev>
In-Reply-To: <254337@nixpkgs.nixlore.dev>
References: <254337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254337#discussion_r1409039761
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maid/test.nix b/pkgs/by-name/ma/maid/test.nix
> @@ -0,0 +1,18 @@
> +{ runCommandLocal, maid }:
> +
> +runCommandLocal { nativeBuildInputs = [ maid ]; }
> +  ''

```suggestion
runCommandLocal "test-maid-run" {
  nativeBuildInputs = [ maid ];
} ''
```

The positional argument for package name is required when calling `runCommandLocal`.
