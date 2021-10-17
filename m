From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for cross compiling to ESP MCUs
Date: Sun, 17 Oct 2021 17:50:52 +0000
Message-ID: <112401.rc730452075@nixpkgs.nixlore.dev>
In-Reply-To: <112401.rc648682964@nixpkgs.nixlore.dev>
References: <112401@nixpkgs.nixlore.dev> <112401.rc648682964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112401#discussion_r730452075
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -137,6 +137,19 @@ rec {
> [...]
> +    libc = "newlib";
> +  };
> +  esp32 = {
> +    config = "xtensa-esp32-elf";
> +    libc = "newlib";
> +  };
> +  esp32s2 = {
> +    config = "xtensa-esp32s2-elf";

> this looks like a very non-standard triple to me? Why not `esp32s2-unknown-none-elf`?

I've tried to research this question. The name of the ISA is xtensa, so that definitely goes in the first position. Then, each vendor can configure the RTL with different features, which Espressif had done here to produce 4 generations of their SoC. These triplets seem to be quite standard as they are used in esp-idf SDK. It won't be easy to impose our names from the downstream, and if the triplets are really wrong, then discussion can be brought e.g. in LLVM where the support is being upstreamed right now.
