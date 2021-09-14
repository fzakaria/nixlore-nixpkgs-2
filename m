From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdfs: init at 2.5.8
Date: Tue, 14 Sep 2021 15:18:54 +0000
Message-ID: <137713.rc708379607@nixpkgs.nixlore.dev>
In-Reply-To: <137713.patch.e3ae16550b1a@nixpkgs.nixlore.dev>
References: <137713@nixpkgs.nixlore.dev> <137713.patch.e3ae16550b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137713#discussion_r708379607
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ docopt requests six ];
> +
> +  checkInputs = [ fastavro nose pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "HdfsCLI: API and command line interface for HDFS.";

```suggestion
    description = "Python API and command line interface for HDFS";
```

No period at the end -> see https://nixos.org/manual/nixpkgs/stable/#var-meta-description

If a heavy use case is the command line then it should also go to `all-packages.nix` with `toPythonApplication`.
