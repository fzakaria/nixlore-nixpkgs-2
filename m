From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.1
Date: Fri, 15 Sep 2023 15:49:48 +0000
Message-ID: <255017.rc1327493104@nixpkgs.nixlore.dev>
In-Reply-To: <255017@nixpkgs.nixlore.dev>
References: <255017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255017#discussion_r1327493104
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/zephyr-sdk/default.nix b/pkgs/development/embedded/zephyr-sdk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.zephyrproject.org/";
> +    description = "Collection of compilers and tools for the Zephyr RTOS";
> +    license = licenses.asl20;
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    maintainers = with maintainers; [ mib ];
> +    sourceProvenance = with sourceTypes; [ binaryFirmware ];

Since there is also code executed on the target CPU
```suggestion
    sourceProvenance = with sourceTypes; [
      binaryFirmware
      binaryNativeCode
    ];
```
