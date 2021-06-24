From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix source name
Date: Thu, 24 Jun 2021 11:51:09 +0000
Message-ID: <127996.rc657876343@nixpkgs.nixlore.dev>
In-Reply-To: <127996.rc657845810@nixpkgs.nixlore.dev>
References: <127996@nixpkgs.nixlore.dev> <127996.rc657845810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127996#discussion_r657876343
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
> @@ -34,6 +34,7 @@ in
>      version = "1.57.1";
>      pname = "vscodium";
>  
> +    sourceExecutableName = "codium";
>      executableName = "codium";

The variables may hold the same value (or not), but their purpose is very different. `executableName` is what we want the output to be, so you can call `$ codium`, whereas `sourceExecutableName` is governed entirely by Microsoft, or whoever generates the archive we download.

But I think setting it to `executableName` per default is a good idea 👍
