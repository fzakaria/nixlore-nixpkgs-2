From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddosify: 0.8.0 -> 0.8.1
Date: Fri, 05 Aug 2022 13:25:47 +0000
Message-ID: <182773.rc938810448@nixpkgs.nixlore.dev>
In-Reply-To: <182773.patch.cdd80e17ef7e@nixpkgs.nixlore.dev>
References: <182773@nixpkgs.nixlore.dev> <182773.patch.cdd80e17ef7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182773#discussion_r938810448
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ddosify/default.nix b/pkgs/development/tools/ddosify/default.nix
> @@ -2,20 +2,22 @@
> [...]
>  
>    vendorSha256 = "sha256-mq82KNa01gHvW+RUREra+ysaJ1YWIwX0v/uYMxmFN4M=";
>  
>    ldflags = [
> -    "-s -w"
> +    "-s" "-w"
>      "-X main.GitVersion=${version}"
> +    "-X main.GitCommit=${version}"

```suggestion
    "-X main.GitCommit=${version}"
```
`version` is not the commit. Either you should leave this empty or add the commit (which is likely going to need a proper update script)
