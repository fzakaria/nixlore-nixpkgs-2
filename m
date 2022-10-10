From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Mon, 10 Oct 2022 20:53:21 +0000
Message-ID: <195082.rc991632513@nixpkgs.nixlore.dev>
In-Reply-To: <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r991632513
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
> @@ -0,0 +1,102 @@
> [...]
> +        description = lib.mdDoc "Programs that are left untouched; merged with `$(dirname $(realpath $(which system76-scheduler)))/../data/exceptions.ron`.";
> +      };
> +
> +      assignments = lib.mkOption {
> +        type = lib.RON.types.map (lib.types.listOf lib.types.str);
> +        default = [];
> +        description = lib.mdDoc "Assignments of priorities to programs; merged with `$(dirname $(realpath $(which system76-scheduler)))/../data/assignments.ron`.";
> +      };

How about just making this be `assignmentPaths` instead, allowing users to point to a RON file? Then we don't need to be involved in RON at all. In any case, options like these need to link to upstream documentation on how to specify configurations.
