From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Sun, 04 Sep 2022 11:38:07 +0000
Message-ID: <188322.rc962298547@nixpkgs.nixlore.dev>
In-Reply-To: <188322.patch.1b8e3d4dbced@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev> <188322.patch.1b8e3d4dbced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#discussion_r962298547
X-GitHub-Login: SuperSandro2000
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

```suggestion
    if ! test -x "$loaderPath"; then
```
Isn't that enough?
