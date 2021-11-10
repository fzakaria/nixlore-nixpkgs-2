From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roomeqwizard: init at 5.20.4
Date: Wed, 10 Nov 2021 09:55:55 +0000
Message-ID: <145322.rc746426744@nixpkgs.nixlore.dev>
In-Reply-To: <145322.patch.96d3ab5d5ca3@nixpkgs.nixlore.dev>
References: <145322@nixpkgs.nixlore.dev> <145322.patch.96d3ab5d5ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145322#discussion_r746426744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roomeqwizard/default.nix b/pkgs/applications/audio/roomeqwizard/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +in runCommand "roomeqwizard-${version}" {
> +  inherit pname version;
> +
> +  src = fetchurl {
> +    url = "https://www.roomeqwizard.com/installers/REW_linux_${
> +        lib.replaceChars [ "." ] [ "_" ] version
> +      }.sh";

```suggestion
    url = "https://www.roomeqwizard.com/installers/REW_linux_${lib.replaceChars [ "." ] [ "_" ] version}.sh";
```
