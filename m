From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 5.32.1 -> 5.37.2
Date: Mon, 18 Oct 2021 19:17:04 +0000
Message-ID: <142097.rc731240536@nixpkgs.nixlore.dev>
In-Reply-To: <142097.patch.d52cc3154acc@nixpkgs.nixlore.dev>
References: <142097@nixpkgs.nixlore.dev> <142097.patch.d52cc3154acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142097#discussion_r731240536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -1,23 +1,24 @@
> [...]
>  
> -    goPackagePath = "github.com/mattermost/mattermost-server";
> +    vendorSha256 = null;
> +    doCheck = false;
>  
>      ldflags = [
> -      "-X ${goPackagePath}/model.BuildNumber=nixpkgs-${version}"
> +      "-X github.com/mattermost/mattermost-server/v${lib.versions.major version}/model.BuildNumber=${version}"

```suggestion
      "-s" "-w" "-X github.com/mattermost/mattermost-server/v${lib.versions.major version}/model.BuildNumber=${version}"
```
