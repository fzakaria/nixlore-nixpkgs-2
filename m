From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Thu, 24 Aug 2023 16:56:44 +0000
Message-ID: <250753.rc1304621291@nixpkgs.nixlore.dev>
In-Reply-To: <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1304621291
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -1,91 +1,177 @@
> [...]
> +    sha256 = "sha256-vJo1YfC2AJIbbRj/zTfcOUmi0Oj9v64NfA9MfK8ecoY=";
> +  };
> +  glad = fetchFromGitHub {
> +    owner = pname;
> +    repo = "glad";
> +    rev = "ef8c5508e72456b714820c98e034d9a55b970650";
> +    sha256 = "sha256-u9Vec7XLhE3xW9vzM7uuf+b18wZsh/VMtGbB6nMVlno=";
> +  };

Last commit three years ago: https://github.com/arrayfire/glad. The source file itself is code-generated as far as I understand, and five years ago too. Maybe we can open an issue upstream and ask if they'd rather move this file in-tree? Seems like people do do that:

```
❯ nix-locate glad.h
solarus.dev                                      86,783 r /nix/store/3ja2p677xm5n3dp0birqn68h79ya6gw2-solarus-1.6.4-dev/include/solarus/third_party/glad/glad.h
ogre.out                                        257,744 r /nix/store/jcgymfph26gv49nh6nbx994cv20k73r6-ogre-13.6.3/include/OGRE/RenderSystems/glad/glad/glad.h
```

Better yet, we could open an issue about migrating to GLEW instead?

I don't know if want to codegen and package our own glad, I've never used it myself
