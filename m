From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] goflow2: init at 1.3.3
Date: Wed, 17 May 2023 14:27:30 +0000
Message-ID: <232430.rc1196611676@nixpkgs.nixlore.dev>
In-Reply-To: <232430.patch.f4924a07589f@nixpkgs.nixlore.dev>
References: <232430@nixpkgs.nixlore.dev> <232430.patch.f4924a07589f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232430#discussion_r1196611676
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goflow2/default.nix b/pkgs/tools/networking/goflow2/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "netsampler";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-YZuF3O1/Ycn2gFK9i1D/W8F16B6NEift5PYbv8yqUHk=";
> +  };
> +

this fixes `goflow2 -v`

```suggestion

  ldflags = [
    "-s"
    "-w"
    "-X=main.version=${version}"
  ];

```
