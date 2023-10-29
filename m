From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Sun, 29 Oct 2023 13:16:43 +0000
Message-ID: <257760.rc1375435788@nixpkgs.nixlore.dev>
In-Reply-To: <257760.patch.ff77d3c40992@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.patch.ff77d3c40992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1375435788
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Port of Facebook's LLaMA model in C/C++";
> +    homepage = "https://github.com/ggerganov/llama.cpp/";
> +    license = licenses.mit;
> +    mainProgram = "llama-cpp-main";
> +    maintainers = with maintainers; [ dit7ya elohmeier ];
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

```suggestion
    broken = stdenv.isDarwin && stdenv.isx86_64;
    platforms = platforms.unix;
```
