From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sat, 12 Nov 2022 18:14:28 +0000
Message-ID: <197613.rc1020790331@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1020790331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -1,37 +1,90 @@
> [...]
> +
> +    wrapProgram $out/bin/coder --prefix PATH : ${lib.makeBinPath [ terraform ]}
>    '';
> 
>    meta = with lib; {
>      description = "Remote development environments on your infrastructure provisioned with Terraform";
> -    homepage = "https://coder.com";
> +    longDescription = "Offload your team's development from local workstations to cloud servers. Onboard developers in minutes. Build, test and compile at the speed of the cloud. Keep your source code and data behind your firewall.";

```suggestion
    longDescription = ''
      Offload your team's development from local workstations to cloud servers.
      Onboard developers in minutes. Build, test and compile at the speed of the cloud.
      Keep your source code and data behind your firewall.
    '';
```
