From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: 1.7.0 -> 1.8.0
Date: Mon, 18 Jan 2021 11:10:16 +0000
Message-ID: <107442.rc559489156@nixpkgs.nixlore.dev>
In-Reply-To: <107442.patch.e17b5b5b5f26@nixpkgs.nixlore.dev>
References: <107442@nixpkgs.nixlore.dev> <107442.patch.e17b5b5b5f26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107442#discussion_r559489156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -26,13 +26,22 @@ stdenv.mkDerivation rec {
>      zcat Payload | cpio -i
>    '';
>  
> +  dontStrip = stdenv.isDarwin;
> +
> +  postPhases = [ "postInstall" ];
> +
> +  nativeBuildInputs = [ installShellFiles ] ++ stdenv.lib.optionals stdenv.isLinux [ autoPatchelfHook ];

```suggestion
  nativeBuildInputs = [ installShellFiles ]
    ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
```
