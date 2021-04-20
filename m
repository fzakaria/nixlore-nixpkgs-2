From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Tue, 20 Apr 2021 15:42:39 +0000
Message-ID: <119819.rc616810205@nixpkgs.nixlore.dev>
In-Reply-To: <119819.rc615481441@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev> <119819.rc615481441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#discussion_r616810205
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -96,16 +97,17 @@ in buildPythonApplication rec {
>    ] ++ gstDeps;
>  
>    propagatedBuildInputs = [
> -    evdev
> +    dbus-python
>      distro
> +    evdev
> +    importlib-metadata

ah, yes, you're right, it was from the keyring dependency
```
  File "/nix/store/v8by6mqpn6gx361zlq2g97rd4mw7lwd1-python3.8-keyring-23.0.1/lib/python3.8/site-packages/keyring/backend.py", line 12, in <module>
    import importlib_metadata as metadata
ModuleNotFoundError: No module named 'importlib_metadata'
```
