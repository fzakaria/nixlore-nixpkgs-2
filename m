From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 15:21:15 +0000
Message-ID: <208376.rc1063526733@nixpkgs.nixlore.dev>
In-Reply-To: <208376.rc1063483548@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.rc1063483548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063526733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  vendorHash = "sha256-43bUvEwuppizLybj32eolSdpnqGJkkdA53/uBZkCrDc=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/ava-labs/avalanchego/version.GitCommit=${version}"
> +  ];
> +

Patching go.sum like this is bound to make go.mod unhappy. Please use a patch file.
