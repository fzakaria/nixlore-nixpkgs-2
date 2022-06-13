From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norouter: init at 0.6.4
Date: Mon, 13 Jun 2022 07:15:10 +0000
Message-ID: <177445.rc895396000@nixpkgs.nixlore.dev>
In-Reply-To: <177445.patch.8fbe78de2659@nixpkgs.nixlore.dev>
References: <177445@nixpkgs.nixlore.dev> <177445.patch.8fbe78de2659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177445#discussion_r895396000
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/norouter/default.nix b/pkgs/tools/networking/norouter/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  subPackages = [ "cmd/norouter" ];
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/norouter --version | grep ${version} > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    description = "NoRouter: IP-over-Stdio. The easiest multi-host & multi-cloud networking ever. No root privilege is required. ";

E.g., something like that:

```suggestion
    description = "Tool to handle unprivileged networking by using multiple loopback addresses";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
