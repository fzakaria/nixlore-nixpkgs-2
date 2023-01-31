From: "elvetemedve" <elvetemedve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: add Systemd sandboxing configuration
Date: Tue, 31 Jan 2023 19:08:05 +0000
Message-ID: <211096.rc1092365696@nixpkgs.nixlore.dev>
In-Reply-To: <211096.rc1071326529@nixpkgs.nixlore.dev>
References: <211096@nixpkgs.nixlore.dev> <211096.rc1071326529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211096#discussion_r1092365696
X-GitHub-Login: elvetemedve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -60,6 +60,56 @@ in
> [...]
>          Restart = "on-failure";
> +        
> +        # Sandboxing
> +        CapabilityBoundingSet = [
> +          "CAP_NET_BIND_SERVICE"
> +        ];
> +        ExecPaths = [
> +          "${builtins.storeDir}"

Sorry, I haven't noticed this one.
If I remember correctly it does not start if I leave `ExecPath` empty. I assume that's because the `jackett` binary is wrapped in a Bash script (`Jackett`) which is run by the Systemd service.
Though I agree about the updater part.

Unfortunately I can't try it out at the moment as Nix tries to rebuild Jackett from source and I've got 2 tests failing:
```
Test Run Failed.
Total tests: 125
     Passed: 123
     Failed: 2
 Total time: 3.1566 Seconds
error: builder for '/nix/store/9ldqqgn50faafn5l27j871yf2wc4qd3q-jackett-0.20.2264.drv' failed with exit code 1

```
