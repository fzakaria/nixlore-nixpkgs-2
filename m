From: "kode54" <kode54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Fix "Save as Admin" #49643
Date: Fri, 30 Oct 2020 00:58:10 +0000
Message-ID: <102010.rc514649116@nixpkgs.nixlore.dev>
In-Reply-To: <102010.rc514120289@nixpkgs.nixlore.dev>
References: <102010@nixpkgs.nixlore.dev> <102010.rc514120289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102010#discussion_r514649116
X-GitHub-Login: kode54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -69,6 +69,16 @@ in
>      dontBuild = true;
>      dontConfigure = true;
>  
> +    patchPhase =
> +      if system != "x86_64-darwin" then ''

As I suspected:

https://github.com/jorangreef/sudo-prompt/blob/master/index.js

sudo-prompt uses a completely different code path on macOS/Darwin to achieve the sudo prompt, going as far as bundling a special program in a zip file, unpacking it, and running it, to elevate the requested command.

The above patch for `/bin/bash` and `/usr/bin/pkexec` processes only applies to NixOS, and any other Linux system adhering to Nix file paths for these two utilities.

I wasn't sure if this was the correct way to limit it, though. I took the hint from the install process, which gates Darwin specific install process from everything else, since only Darwin will be installing a single .app bundle.

I'm just going to guess Nix doesn't target native Windows? If it does, then this check should specifically apply only to Linux versions.
