From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sat, 09 Oct 2021 09:27:51 +0000
Message-ID: <140921.rc725462266@nixpkgs.nixlore.dev>
In-Reply-To: <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725462266
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  desktopItem = makeDesktopItem {
> +    name = pname;
> +    exec = "tutanota-desktop";
> +    icon = "/PATH/opt/tutanota-desktop/resources/icons/logo-solo-red.png";

You can use `placeholder` and remove the post-processing with `sed`. See the documentation for `placeholder` here [1].

[1] https://nixos.org/manual/nix/stable/#ssec-builtins

```suggestion
    icon = "${placeholder "out"}/opt/tutanota-desktop/resources/icons/logo-solo-red.png";
```
