From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-commander: init at unstable-2021-04-18
Date: Tue, 20 Apr 2021 17:03:15 +0000
Message-ID: <119895.rc616877805@nixpkgs.nixlore.dev>
In-Reply-To: <119895.patch.45696ca73c8c@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev> <119895.patch.45696ca73c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895#discussion_r616877805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pkgs.cacert ] ++
> +    (with pkgs.python38Packages; [
> +      matrix-nio
> +      magic
> +      markdown
> +      pillow
> +      urllib3
> +    ]);

```suggestion
  propagatedBuildInputs = [ cacert ]
    ++ (with python3Packages; [
      matrix-nio
      magic
      markdown
      pillow
      urllib3
    ]);
```
