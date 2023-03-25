From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Sat, 25 Mar 2023 00:30:26 +0000
Message-ID: <222580.rc1148169904@nixpkgs.nixlore.dev>
In-Reply-To: <222580.patch.b3d14d0cb21e@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.patch.b3d14d0cb21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1148169904
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.tests.version = testers.testVersion {package = zf;};
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/natecraddock/zf";
> +    description = "A commandline fuzzy finder that prioritizes matches on filenames";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ dit7ya mmlb ];

No one will follow this suggestion, explaining for the millionth time the baddies of "nested `with`" is a misery business.

```suggestion
  meta = {
    homepage = "https://github.com/natecraddock/zf";
    description = "A commandline fuzzy finder that prioritizes matches on filenames";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ dit7ya mmlb ];
```
