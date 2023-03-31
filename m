From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 02:31:52 +0000
Message-ID: <224008.rc1153953086@nixpkgs.nixlore.dev>
In-Reply-To: <224008.patch.2d9d71d9b232@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev> <224008.patch.2d9d71d9b232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#discussion_r1153953086
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -34,13 +35,35 @@ let
> [...]
>        '';
>  
> +      nativeBuildInputs = [ installShellFiles ];
> +
> +      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
> +      completionBash = "complete -C terraform terraform\n";
> +      # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/zsh.go
> +      completionZsh =  "complete -C terraform terraform\n";

It does more than this.
```
// autoload -U +X bashcompinit && bashcompinit"
// complete -C </path/to/completion/command> <command>
```
```
func (zsh) cmd(cmd, bin string) string {
	return fmt.Sprintf("complete -o nospace -C %s %s", bin, cmd)
}
```
