From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: init at 0.41.2
Date: Sun, 28 May 2023 16:10:27 +0000
Message-ID: <234634.rc1208587257@nixpkgs.nixlore.dev>
In-Reply-To: <234634.rc1208582687@nixpkgs.nixlore.dev>
References: <234634@nixpkgs.nixlore.dev> <234634.rc1208582687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234634#discussion_r1208587257
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/containerlab/default.nix b/pkgs/tools/networking/containerlab/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  vendorHash = "sha256-dumXV5o/x4rqvX3tATsWFXz6DSowTSgaiHvzFoQaDIw=";
> +
> +  ldflags = [ "-s" "-w" "-X" "github.com/srl-labs/containerlab/cmd.version=${version}" "-X" "github.com/srl-labs/containerlab/cmd.commit=${src.rev}" "-X" "github.com/srl-labs/containerlab/cmd.date=1970-01-01T00:00:00Z" ];
> +
> +  meta = with lib; {
> +    description = "container-based networking lab";
> +    homepage = "https://containerlab.dev/";
> +    changelog = "https://github.com/srl-labs/containerlab/releases/tag/v0.41.2";

That's within the `with lib;` scope.
It does work, but from what I can tell, the following is slightly more preferred (lately):

```suggestion
    changelog = "https://github.com/srl-labs/containerlab/releases/tag/${src.rev}";
```

Furthermore, you could also drop the `with lib;` and use

```nix
{
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ janik ];
}
```

:)
