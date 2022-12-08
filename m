From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: init at 1.0.4
Date: Thu, 08 Dec 2022 15:44:46 +0000
Message-ID: <205008.rc1043508300@nixpkgs.nixlore.dev>
In-Reply-To: <205008.rc1042829219@nixpkgs.nixlore.dev>
References: <205008@nixpkgs.nixlore.dev> <205008.rc1042829219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205008#discussion_r1043508300
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "sha256-hPRwjyARaJIjW6YSC7PdPgyao96lSHd5JGEtBLLM+Rg=";
> +  };
> +
> +  patches = [ ./download-models.patch ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ SDL2 ];

FYI you need to add `darwin` as the function argument for the expression in the file, and then add the `Accelerate` value as I described, above.

With your change, I get this message.

```console
> nix build -L 'github:dit7ya/nixpkgs/openai-whisper-cpp#openai-whisper-cpp'
error: Function called without required argument "Accelerate" at /nix/store/946xw29yrsryccz32d1k9m74h4315awr-source/pkgs/tools/audio/openai-whisper-cpp/default.nix:7
```

As I said: if nobody else comes to it, I can take a look, myself, at the weekend, but before then I can't make time to do anything other than a few test runs.
