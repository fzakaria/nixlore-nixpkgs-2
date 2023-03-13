From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mermerd: init at 0.6.1.
Date: Mon, 13 Mar 2023 14:47:25 +0000
Message-ID: <220969.rc1134085965@nixpkgs.nixlore.dev>
In-Reply-To: <220969.patch.0f695a44a5f9@nixpkgs.nixlore.dev>
References: <220969@nixpkgs.nixlore.dev> <220969.patch.0f695a44a5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220969#discussion_r1134085965
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/mermerd/default.nix b/pkgs/development/tools/database/mermerd/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildGoModule rec {
> +  pname = "mermerd";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "KarnerTh";
> +    repo = "mermerd";
> +    rev = "v${version}";

The automated update process works smoother if we try not to get in trouble with branch/tags confusion in upstream repos.

```suggestion
    rev = "refs/tags/v${version}";
```
