From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Sun, 23 Jan 2022 23:16:04 +0000
Message-ID: <155134.rc790345069@nixpkgs.nixlore.dev>
In-Reply-To: <155134.rc790176887@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.rc790176887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r790345069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +    # crashes looking for libfuse in build_ext (?)
> +    doCheck = false;
> +
> +    propagatedBuildInputs = [
> +      fusepyng
> +    ];
> +  };

> I considered that but wouldn't that mean I'd be the maintainer for those packages?

You are the maintainer of those packages anyway 🙃 but if they sit in this file they are likely to be out of date and not receive important updates and most python updates are usually done by python-unstable runs anyway.

> I'm only interested in maintaining this dbxfs application really.

Well, if dependencies are missing there is no real choice. Also adding things like pythonImportChecks or proper checks make sure the packages don't silently break.
