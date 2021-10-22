From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftctl: init at 0.15.0
Date: Fri, 22 Oct 2021 01:59:35 +0000
Message-ID: <138494.rc734178167@nixpkgs.nixlore.dev>
In-Reply-To: <138494.rc733917630@nixpkgs.nixlore.dev>
References: <138494@nixpkgs.nixlore.dev> <138494.rc733917630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138494#discussion_r734178167
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    # Disable check for latest version and telemetry, which are opt-out.
> +    # Making it out-in is quite a job, and why bother?
> +    find -name '*.go' \
> +      | xargs sed -i 's,https://2lvzgmrf2e.execute-api.eu-west-3.amazonaws.com/,https://0.0.0.0/,g'
> +
> +    # and remove corresponding flags from --help, so things look tidy.
> +    find -name driftctl.go | \
> +      xargs sed -i -e '/("no-version-check"/ d'  -e '/("disable-telemetry"/ d'

I don't know. From my experience of my other PR, patch-less solutions seems to be preferred in Nixpkgs. I can make patch, though, no problem.
