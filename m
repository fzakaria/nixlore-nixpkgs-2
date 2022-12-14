From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 16:12:02 +0000
Message-ID: <192285.rc1048670686@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045150178@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045150178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048670686
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1031 @@
> [...]
> +
> +        RuntimeDirectory = "akkoma";
> +        RuntimeDirectoryMode = "0711";
> +        RuntimeDirectoryPreserve = true;
> +        StateDirectory = "akkoma akkoma/static akkoma/uploads";
> +        StateDirectoryMode = "0700";
> +
> +        BindReadOnlyPaths = [ "/etc/hosts" "/etc/resolv.conf" ]

These options on their own do not do that.

Except for the frontend files, these are essentially no‐ops if `confinement.enable` is not enabled.

Even though there is an automated test that runs with confinement enabled I was asked to not enable it by default.
