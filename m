From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plexamp: add darwin pkgs
Date: Wed, 09 Aug 2023 12:53:58 +0000
Message-ID: <248091.rc1288437416@nixpkgs.nixlore.dev>
In-Reply-To: <248091.patch.7c45a46aa967@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev> <248091.patch.7c45a46aa967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091#discussion_r1288437416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/darwin.nix b/pkgs/applications/audio/plexamp/darwin.nix
> @@ -0,0 +1,42 @@
> [...]
> +            sha256 = "sha256-gXJySo/8LwDkyR0mJNou5BD+7oxx6Crmcatf/uyMTjQ=";
> +          }
> +      );
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontFixup = true;

```suggestion
  dontBuild = true;
```

disabling patches here just complicates things when users want to apply patches locally and it doesn't break things. Probably the same with configure.

Why not fixup?
