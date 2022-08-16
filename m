From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 13:21:12 +0000
Message-ID: <186917.rc946770304@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.b2da849c1c4c@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.b2da849c1c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946770304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/vosk/kaldi.nix b/pkgs/tools/audio/vosk/kaldi.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  postPatch = ''
> +    # disable script (requires .git) and hardcode version
> +    echo > base/get_version.sh
> +    ln -s ${writeText "version.h" ''
> +      #define KALDI_VERSION "${version}"
> +      #define KALDI_GIT_HEAD "${rev}"
> +    ''} base/version.h

```suggestion
    echo '#define KALDI_VERSION "${version}"
    #define KALDI_GIT_HEAD "${rev}"
    ' > base/get_version.sh
```
