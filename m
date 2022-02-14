From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-tui: init at 0.1.0
Date: Mon, 14 Feb 2022 22:02:43 +0000
Message-ID: <159993.rc806275488@nixpkgs.nixlore.dev>
In-Reply-To: <159993.rc806030178@nixpkgs.nixlore.dev>
References: <159993@nixpkgs.nixlore.dev> <159993.rc806030178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159993#discussion_r806275488
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-tui/default.nix b/pkgs/applications/virtualization/podman-tui/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/containers/podman-tui";
> +    description = "Podman Terminal UI";
> +    license = licenses.asl20;
> +    maintainers = teams.podman.members;

I don't think this package should be added to the `podman` team, it isn't a dependency like `conmon` or one of the main tools like e.g. `skopeo`. 

We'll probably be adding more "required" packages to the team soon (https://github.com/NixOS/nixpkgs/pull/156800) anyway.

Edit; I realise `podman-compose` is in the team, I'd rather remove it from the team than add more of these types of packages.
