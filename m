From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 24 May 2021 01:39:45 +0000
Message-ID: <124055.rc637638171@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637467116@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637467116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637638171
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "plausible";
> +    repo = "analytics";
> +    rev = "v${version}";
> +    sha256 = "03lm1f29gwwixnhgjish5bhi3m73qyp71ns2sczdnwnbhrw61zps";
> +  };
> +
> +  mixDeps = beamPackages.fetchMixDeps {

I started testing it a couple of weeks ago, so basically take my opinion with a grain of salt.
However so far, I like it. I'm actually interested in figuring out the rough edges, so if you are interested, I can help with any problem you encounter with it. I worked with the person who did the PR to understand properly was was happening and potential failures. I'm by no means a mix expert, but I'm fairly confident we could get this to work should you encounter any problem. So if you like the nix approach better, I would say go for it!
I tested on plausible and it does generate a 1000 lines deps.nix file though. I think those are pretty standard dependencies, so not a problem, but if you don't want to bother with this, it makes sense too.
