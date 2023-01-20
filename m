From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Fri, 20 Jan 2023 14:39:50 +0000
Message-ID: <210666.rc1082628931@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1082628931
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,238 @@
> [...]
> +                The command to execute in case the host shall be suspended. This line can contain additional command line arguments to the command to execute.
> +              '';
> +            };
> +            wakeup_cmd = mkOption {
> +              default = ''sh -c 'echo 0 > /sys/class/rtc/rtc0/wakealarm && echo {timestamp:.0f} > /sys/class/rtc/rtc0/wakealarm' '';
> +              type = with types; str;
> +              description = mdDoc ''
> +                The command to execute for scheduling a wake up of the system. The given string is processed using Python’s `str.format()` and a format argument called `timestamp` encodes the UTC timestamp of the planned wake up time (float). Additionally `iso` can be used to acquire the timestamp in ISO 8601 format.

editor's nit: some line breaks would be very nice at col ~80-100
```suggestion
                The command to execute for scheduling a wake up
                of the system. The given string is processed using
                Python’s `str.format()` and a format argument called
                `timestamp` encodes the UTC timestamp of the
                planned wake up time (float). Additionally `iso` can be
                used to acquire the timestamp in ISO 8601 format.
```
