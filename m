From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator: 4.1.6 -> 4.2.0
Date: Fri, 03 Mar 2023 17:31:35 +0000
Message-ID: <217069.rc1124795892@nixpkgs.nixlore.dev>
In-Reply-To: <217069.patch.043b2de66ea7@nixpkgs.nixlore.dev>
References: <217069@nixpkgs.nixlore.dev> <217069.patch.043b2de66ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217069#discussion_r1124795892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2769,7 +2769,17 @@ with pkgs;
>  
>    audiowaveform = callPackage ../tools/audio/audiowaveform { };
>  
> -  authenticator = callPackage ../applications/misc/authenticator { };
> +  authenticator = callPackage ../applications/misc/authenticator {
> +    # Remove when GTK is upgraded past 4.8
> +    # https://github.com/NixOS/nixpkgs/issues/216770
> +    gtk4 = gtk4.overrideAttrs (attrs: rec {

```suggestion
    gtk4 = gtk4.overrideAttrs (_: rec {
```
