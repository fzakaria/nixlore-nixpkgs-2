From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 14:34:46 +0000
Message-ID: <208376.rc1063483548@nixpkgs.nixlore.dev>
In-Reply-To: <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063483548
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  vendorHash = "sha256-43bUvEwuppizLybj32eolSdpnqGJkkdA53/uBZkCrDc=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/ava-labs/avalanchego/version.GitCommit=${version}"
> +  ];
> +

```suggestion
# patch zondax/hid dependency manually on darwin until https://github.com/ava-labs/avalanchego/pull/1194 is merged
  postPatch = lib.optionalString stdenv.isDarwin ''
    substituteInPlace go.mod \
      --replace 'github.com/zondax/hid v0.9.1-0.20220302062450-5552068d2266' 'github.com/zondax/hid v0.9.1'
    substituteInPlace go.sum \
      --replace 'github.com/zondax/hid v0.9.0/go.mod h1:l5wttcP0jwtdLjqjMMWFVEE7d1zO0jvSPA9OPZxWpEM=' 'github.com/zondax/hid v0.9.1 h1:gQe66rtmyZ8VeGFcOpbuH3r7erYtNEAezCAYu8LdkJo=' \
      --replace 'github.com/zondax/hid v0.9.1-0.20220302062450-5552068d2266/go.mod h1:l5wttcP0jwtdLjqjMMWFVEE7d1zO0jvSPA9OPZxWpEM=' 'github.com/zondax/hid v0.9.1/go.mod h1:l5wttcP0jwtdLjqjMMWFVEE7d1zO0jvSPA9OPZxWpEM='
  '';
```

Edit: use patch instead.
