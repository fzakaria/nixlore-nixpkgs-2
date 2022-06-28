From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: make systemd optional
Date: Tue, 28 Jun 2022 10:41:47 +0000
Message-ID: <168453.rc908326938@nixpkgs.nixlore.dev>
In-Reply-To: <168453.rc907828844@nixpkgs.nixlore.dev>
References: <168453@nixpkgs.nixlore.dev> <168453.rc907828844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168453#discussion_r908326938
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
> @@ -41,8 +41,9 @@ in buildGoModule rec {
>        "-X ${goPackagePath}/pkg/collector/py.pythonHome=${python}"
>        "-r ${python}/lib"
>      ];
> +    buildTags = extraTags ++ lib.optionals withSystemd ["systemd"];
>    in ''
> -    buildFlagsArray=( "-tags" "ec2 systemd cpython process log secrets ${lib.concatStringsSep " " extraTags}" "-ldflags" "${ldFlags}")
> +    buildFlagsArray=( "-tags" "ec2 cpython process log secrets ${lib.concatStringsSep " " buildTags}" "-ldflags" "${ldFlags}")

@SuperSandro2000 I wasn't sure if this is the change you were after. If not, could you add some more details, or link to an example, please?
