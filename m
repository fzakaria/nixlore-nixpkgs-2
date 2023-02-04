From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Sat, 04 Feb 2023 15:06:45 +0000
Message-ID: <211321.rc1096547677@nixpkgs.nixlore.dev>
In-Reply-To: <211321.rc1096423254@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev> <211321.rc1096423254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#discussion_r1096547677
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vscode-lldb/default.nix
> @@ -52,6 +52,14 @@ let
>      dontNpmInstall = true;
>    }));
> 
> +  # debugservers on macOS require the 'com.apple.security.cs.debugger'
> +  # entitlement which nixpkgs' lldb-server does not yet provide; see
> +  # <https://github.com/NixOS/nixpkgs/pull/38624> for details
> +  lldbServer = if stdenv.isDarwin then
> +    "/Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver"

Yep — absent a way to get the necessary entitlement on a debugserver provided by nixpkgs, Xcode (or another suitably signed binary) is required. 

That said, maybe there’s a way to prompt users to install it if needed that I’ve missed — do you see one?

(and in any event, thanks for looking this over + for sharing feedback!)
