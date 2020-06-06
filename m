From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.simple-mpv-webui: init at 1.0.0
Date: Sat, 06 Jun 2020 18:12:30 +0000
Message-ID: <89262.rc436288972@nixpkgs.nixlore.dev>
In-Reply-To: <89262.patch.5930a0ea4495@nixpkgs.nixlore.dev>
References: <89262@nixpkgs.nixlore.dev> <89262.patch.5930a0ea4495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89262#discussion_r436288972
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20967,6 +20967,7 @@ in
>    mpvScripts = recurseIntoAttrs {
>      convert = callPackage ../applications/video/mpv/scripts/convert.nix {};
>      mpris = callPackage ../applications/video/mpv/scripts/mpris.nix {};
> +    simple-mpv-webui = callPackage ../applications/video/mpv/scripts/simple-mpv-webui.nix {};

Perhaps:

```suggestion
    simple-webui = callPackage ../applications/video/mpv/scripts/simple-mpv-webui.nix {};
```

Or even:

```suggestion
    webui = callPackage ../applications/video/mpv/scripts/simple-mpv-webui.nix {};
```

It's up to your decision. The last option seems more concise :thinking: ... The reasoning is that `mpv` is already in the attribute path of this derivation.
