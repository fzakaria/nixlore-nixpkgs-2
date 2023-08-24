From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamguard-cli: init at 0.12.0
Date: Thu, 24 Aug 2023 12:40:27 +0000
Message-ID: <251050.rc1304262224@nixpkgs.nixlore.dev>
In-Reply-To: <251050.patch.e4bc74c91375@nixpkgs.nixlore.dev>
References: <251050@nixpkgs.nixlore.dev> <251050.patch.e4bc74c91375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251050#discussion_r1304262224
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/steamguard-cli/default.nix b/pkgs/tools/security/steamguard-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A linux utility for generating 2FA codes for Steam and managing Steam trade confirmations.";
> +    homepage = "https://github.com/dyc3/steamguard-cli";
> +    changelog = "https://github.com/dyc3/steamguard-cli/releases/tag/v${version}";
> +    license = with licenses; [ gpl3Only ];
> +    maintainers = with maintainers; [ surfaceflinger ];
> +    mainProgram = "steamguard";

```suggestion
    mainProgram = "steamguard";
    platforms = platforms.linux;
```

Don't forget to set platform to linux.
Looks like steamguard-cli is not compatible with MacOS

MacOS build fails with:

```console
       >   = note: ld: framework not found Security
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

Not sure if we want to build the binary for MacOS because the upstream repository does not state whether the tool is compatible with this platform.

Otherwise we can try to add the missing darwin dependencies (Security).
