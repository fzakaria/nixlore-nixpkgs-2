From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: fix and update to latest master
Date: Sun, 22 Jan 2023 11:26:37 +0000
Message-ID: <197545.rc1083434895@nixpkgs.nixlore.dev>
In-Reply-To: <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
References: <197545@nixpkgs.nixlore.dev> <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197545#discussion_r1083434895
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -1,27 +1,43 @@
> [...]
> +    gtk3
> +    libsoup
> +    libsecret
>    ];
>  
> -  propagatedBuildInputs = [
> -    pygobject3 freezegun mock
> +  propagatedBuildInputs = with python.pkgs; [

Why this? Stuff in `pkgs/development/python-modules` should just accept Python packages as arguments.

Not that apps that are not meant to be used as Python libraries belong in this directory. But if the file is moved, it should be done in a separate commit from the changes, so that Git can still track the history.
