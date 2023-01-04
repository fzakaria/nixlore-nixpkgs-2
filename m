From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 15:59:08 +0000
Message-ID: <208939.rc1061636121@nixpkgs.nixlore.dev>
In-Reply-To: <208939.patch.c764d7ab2ce0@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.patch.c764d7ab2ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1061636121
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontConfigure = true;
> +
> +  doCheck = false;
> +  pythonImportsCheck = [ "openTSNE" ];
> +
> +  meta = with lib; {
> +    description = "A modular Python implementation of t-Distributed Stochasitc Neighbor Embedding (t-SNE)";
> +    homepage = "https://opentsne.readthedocs.io/en/latest/";

`meta.changelog` is picked-up by tools (e.g., `nix-update`).

```suggestion
    homepage = "https://opentsne.readthedocs.io/";
    changelog = "https://github.com/pavlin-policar/openTSNE/releases/tag/v${version}";
```
