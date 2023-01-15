From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eris-go: init at 20230114
Date: Sun, 15 Jan 2023 20:45:27 +0000
Message-ID: <210271.rc1070685766@nixpkgs.nixlore.dev>
In-Reply-To: <210271.rc1070680233@nixpkgs.nixlore.dev>
References: <210271@nixpkgs.nixlore.dev> <210271.rc1070680233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210271#discussion_r1070685766
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/eris-go/default.nix b/pkgs/servers/eris-go/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-DDV7LUnGnf24qQ2I9I4MDUx87s1+yDhisVz/Jw4XU6k=";
> +
> +  postInstall = "cp $out/bin/eris-get $out/bin/eris-put";
> +  # eris-get is a multicall binary
> +
> +  checkPhase = "go test";

I get this as a default:
```
runHook preCheck
# We do not set trimpath for tests, in case they reference test assets
export GOFLAGS=${GOFLAGS//-trimpath/}

for pkg in $(getGoDirs test); do
  buildGoDir test \"$pkg\"
done

runHook postCheck
```
