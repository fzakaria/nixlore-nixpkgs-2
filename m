From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: enable CoreML support
Date: Mon, 26 Jun 2023 13:37:17 +0000
Message-ID: <239899.rc1242206950@nixpkgs.nixlore.dev>
In-Reply-To: <239899.patch.44ecf1cd185c@nixpkgs.nixlore.dev>
References: <239899@nixpkgs.nixlore.dev> <239899.patch.44ecf1cd185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239899#discussion_r1242206950
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -28,8 +29,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  buildInputs = [ SDL2 ] ++ lib.optionals stdenv.isDarwin [ Accelerate CoreGraphics CoreVideo ];
> +  buildInputs = [ SDL2 ] ++ lib.optionals stdenv.isDarwin [ Accelerate CoreGraphics CoreML CoreVideo ];
>  
> +  WHISPER_COREML = lib.optionalString stdenv.isDarwin "1";
> +  WHISPER_COREML_ALLOW_FALLBACK = lib.optionalString stdenv.isDarwin "1";

Does the following have any issue?

```suggestion
env = {
  WHISPER_COREML = lib.optionalString stdenv.isDarwin "1";
  WHISPER_COREML_ALLOW_FALLBACK = lib.optionalString stdenv.isDarwin "1";
  };
```
