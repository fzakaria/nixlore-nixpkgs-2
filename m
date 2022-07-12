From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eventstore: 5.0.8 -> 21.10.5, refactor to use buildDotnetModule
Date: Tue, 12 Jul 2022 19:00:43 +0000
Message-ID: <179187.rc919309300@nixpkgs.nixlore.dev>
In-Reply-To: <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
References: <179187@nixpkgs.nixlore.dev> <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179187#discussion_r919309300
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
> @@ -1,80 +1,84 @@
> [...]
> +  projectFile = "src/EventStore.ClusterNode/EventStore.ClusterNode.csproj";
> 
>    doCheck = true;
> +  testProjectFile = "src/EventStore.Projections.Core.Tests/EventStore.Projections.Core.Tests.csproj";
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +  temp="$(mktemp -d)";

Could we use `$HOME` instead? That should already be set to a directory created with `mktemp`. Indentation also seems off:
```suggestion
    temp="$(mktemp -d)";
```
