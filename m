From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use attrname from nodes to refer to machines
Date: Fri, 15 Jul 2022 10:29:31 +0000
Message-ID: <181482.rc922039840@nixpkgs.nixlore.dev>
In-Reply-To: <181482.patch.998380da7ffb@nixpkgs.nixlore.dev>
References: <181482@nixpkgs.nixlore.dev> <181482.patch.998380da7ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181482#discussion_r922039840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -83,10 +83,9 @@ rec {
> [...]
> -      vms = map (m: m.config.system.build.vm) (lib.attrValues nodes);
>  
>        nodeHostNames = let
> -        nodesList = map (c: c.config.system.name) (lib.attrValues nodes);
> +        nodesList = (lib.attrNames nodes);
>        in nodesList ++ lib.optional (lib.length nodesList == 1 && !lib.elem "machine" nodesList) "machine";
>  
>        # TODO: This is an implementation error and needs fixing

This comment was once added to acknowledge the problem that these names were too coupled.

When the `nodes.<name>` names correspond to python identifiers only, and to hostnames/system names only by their default value, we can get rid of this comment and `invalidNodeNames`.

We may still want to validate the attribute names to be valid identifiers, but as an alternative, we could use a dict of nodes in the test script. I don't have a much of an opinion about this choice.
