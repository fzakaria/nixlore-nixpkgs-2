From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eventstore: 5.0.8 -> 21.10.5, refactor to use buildDotnetModule
Date: Mon, 04 Jul 2022 11:38:52 +0000
Message-ID: <179187.rc912917043@nixpkgs.nixlore.dev>
In-Reply-To: <179187.rc912893978@nixpkgs.nixlore.dev>
References: <179187@nixpkgs.nixlore.dev> <179187.rc912893978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179187#discussion_r912917043
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
> @@ -1,72 +1,79 @@
> [...]
> +      --EnableAtomPubOverHttp &
> 
> -  checkPhase = ''
> -    dotnet test src/EventStore.Projections.Core.Tests/EventStore.Projections.Core.Tests.csproj -- RunConfiguration.TargetPlatform=x64
> +    PID=$!
> +
> +    sleep 30s;
> +    kill "$PID";

Yes, theres no way to run it in a way that executes and closes. This script is a little wonky I admit, but I think it's the best way that actually tests execution of this program
