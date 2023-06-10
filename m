From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kfilt: init at 0.0.8
Date: Sat, 10 Jun 2023 10:23:52 +0000
Message-ID: <236962.rc1225264806@nixpkgs.nixlore.dev>
In-Reply-To: <236962.patch.acd7f373d537@nixpkgs.nixlore.dev>
References: <236962@nixpkgs.nixlore.dev> <236962.patch.acd7f373d537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236962#discussion_r1225264806
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kfilt/default.nix b/pkgs/applications/networking/cluster/kfilt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  subPackages = [ "." ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/ryane/kfilt/cmd.Version=${version}"
> +    "-X github.com/ryane/kfilt/cmd.GitCommit=${version}"

```suggestion
    "-X github.com/ryane/kfilt/cmd.GitCommit=${src.rev}"
```

Nit
