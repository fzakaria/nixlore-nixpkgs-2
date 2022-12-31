From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: init at 0.6.38
Date: Sat, 31 Dec 2022 16:26:17 +0000
Message-ID: <208393.rc1059661044@nixpkgs.nixlore.dev>
In-Reply-To: <208393.patch.2e59fd5ffc1a@nixpkgs.nixlore.dev>
References: <208393@nixpkgs.nixlore.dev> <208393.patch.2e59fd5ffc1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208393#discussion_r1059661044
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A minimalistic crossplatform image viewer written in Rust";
> +    homepage = "https://github.com/woelper/oculante";
> +    changelog = "https://github.com/woelper/oculante/blob/${version}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dit7ya ];

Building on darwin seems non-trivial, I think we can just mark it broken for now
```suggestion
    maintainers = with maintainers; [ dit7ya ];
    broken = stdenv.isDarwin;
```
