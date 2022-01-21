From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcluster: init at 0.5.3
Date: Fri, 21 Jan 2022 13:45:17 +0000
Message-ID: <156054.rc789669010@nixpkgs.nixlore.dev>
In-Reply-To: <156054.patch.4ddb05e51a84@nixpkgs.nixlore.dev>
References: <156054@nixpkgs.nixlore.dev> <156054.patch.4ddb05e51a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156054#discussion_r789669010
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/vcluster/default.nix b/pkgs/applications/networking/cluster/vcluster/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "vcluster";
> +  version = "0.5.3";
> +  tag = "v${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "loft-sh";
> +    repo = pname;
> +    rev = tag;

```suggestion

  src = fetchFromGitHub {
    owner = "loft-sh";
    repo = pname;
    rev = "v${version}";
```
Tag also isn't used outside the fetcher, and this is rarely done - better to avoid it
