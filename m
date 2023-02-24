From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: 2.3.0 -> 3.0.18
Date: Fri, 24 Feb 2023 15:47:00 +0000
Message-ID: <218025.rc1117215237@nixpkgs.nixlore.dev>
In-Reply-To: <218025.patch.47782b16c502@nixpkgs.nixlore.dev>
References: <218025@nixpkgs.nixlore.dev> <218025.patch.47782b16c502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218025#discussion_r1117215237
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -2,44 +2,50 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/Desktop-Bridge $out/bin/bridge # The cli is named like that in the upstream repo
>    '';
>  
>    meta = with lib; {
>      homepage = "https://github.com/ProtonMail/proton-bridge";
>      changelog = "https://github.com/ProtonMail/proton-bridge/blob/master/Changelog.md";

```suggestion
    changelog = "https://github.com/ProtonMail/proton-bridge/blob/${srv.rev}/Changelog.md";
```
