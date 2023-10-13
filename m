From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_{22,24}-bin: Mark EOL
Date: Fri, 13 Oct 2023 10:52:56 +0000
Message-ID: <260555.rc1358105502@nixpkgs.nixlore.dev>
In-Reply-To: <260555.patch.204fb0e622f6@nixpkgs.nixlore.dev>
References: <260555@nixpkgs.nixlore.dev> <260555.patch.204fb0e622f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260555#discussion_r1358105502
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
> @@ -39,7 +39,7 @@ let
>        ++ optionals (versionAtLeast version "11.0.0") [ "aarch64-darwin" ]
>        ++ optionals (versionOlder version "19.0.0") [ "i686-linux" ];
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    knownVulnerabilities = optional (versionOlder version "22.0.0" || versions.major version == "23") "Electron version ${version} is EOL";
> +    knownVulnerabilities = optional (versionOlder (versions.major version) "25") "Electron version ${version} is EOL";

```suggestion
    knownVulnerabilities = optional (versionOlder version "25.0.0") "Electron version ${version} is EOL";
```
