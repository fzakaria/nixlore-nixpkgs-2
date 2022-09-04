From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Sun, 04 Sep 2022 16:53:28 +0000
Message-ID: <188322.rc962342264@nixpkgs.nixlore.dev>
In-Reply-To: <188322.rc962298547@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev> <188322.rc962298547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#discussion_r962342264
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,39 +1,127 @@
> [...]
> +    if [[ "$EUID" != 0 ]]; then
> +        echo "error: the scripting-addition loader must ran as root. try 'sudo $0'"
> +        exit 1
> +    fi
> +
> +    loaderPath="/Library/ScriptingAdditions/yabai.osax/Contents/MacOS/mach_loader";
> +
> +    if ! test -f "$loaderPath" || ! test -x "$loaderPath"; then

It is 👍
