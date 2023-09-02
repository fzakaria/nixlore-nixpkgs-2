From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-maat: init at 1.0.3
Date: Sat, 02 Sep 2023 10:48:42 +0000
Message-ID: <208350.rc1313804801@nixpkgs.nixlore.dev>
In-Reply-To: <208350.rc1313798454@nixpkgs.nixlore.dev>
References: <208350@nixpkgs.nixlore.dev> <208350.rc1313798454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208350#discussion_r1313804801
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/code-maat/default.nix b/pkgs/development/tools/code-maat/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-cAaGX9BX27Z2GN583YmhagWsBIygVc0ZDkzbspM9OJw=";
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase =

I've always wondered why these aren't implicit, and one should have instead to make explicit to NOT run pre/post hooks :smile: E.g.
```nix
  # We ignore the default post hook because of XYZ
  runPostInstall = false;

  installPhase = ''
    your commands
  '';
```

Any way, done, nice catch!
