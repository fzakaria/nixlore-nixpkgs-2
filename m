From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Thu, 24 Mar 2022 22:05:48 +0000
Message-ID: <147388.rc834770462@nixpkgs.nixlore.dev>
In-Reply-To: <147388.rc832752503@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.rc832752503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r834770462
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "0.3.0";
> +  tag = "v${version}";
> +  commit = "c8d17bef976649e4dc2428c14c39e30a0f846552";
> +
> +  src = fetchFromGitHub {
> +    owner = "argoproj-labs";
> +    repo = "argocd-autopilot";
> +    rev = "${tag}";

> This removes the commit and adds an extra semi-colon at the end of rev.
> 
> I'm going to make these changes manually, but @bryanasdev000 asked me to add back the commit. So what should it be?

I think by default, a lot of packages Go goes without it, but based on @thiagokokada feedback on https://github.com/NixOS/nixpkgs/pull/163522 we need it to make sure that the application does not behave out of ordinary.

Also, to bot update it will need to work on a update script or else we will need to update it by hand each time.
