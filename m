From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-repo-manager: init at 0.7.16
Date: Thu, 14 Nov 2024 17:32:04 +0000
Message-ID: <220927.rc1842636453@nixpkgs.nixlore.dev>
In-Reply-To: <220927.patch.24f803b0462d@nixpkgs.nixlore.dev>
References: <220927@nixpkgs.nixlore.dev> <220927.patch.24f803b0462d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220927#discussion_r1842636453
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-repo-manager/package.nix b/pkgs/by-name/gi/git-repo-manager/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin (
> +      with darwin.apple_sdk.frameworks; [ CoreServices Security SystemConfiguration ]
> +    );
> +
> +  meta = with lib; {
> +    description = "A git tool to manage worktrees and integrate with GitHub and GitLab";
> +    homepage = "https://hakoerber.github.io/git-repo-manager";
> +    license = licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
