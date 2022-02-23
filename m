From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunner-ssh: init at 1.0
Date: Wed, 23 Feb 2022 11:11:39 +0000
Message-ID: <161443.rc812784558@nixpkgs.nixlore.dev>
In-Reply-To: <161443.patch.a31c55c3a46b@nixpkgs.nixlore.dev>
References: <161443@nixpkgs.nixlore.dev> <161443.patch.a31c55c3a46b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161443#discussion_r812784558
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/addons/krunner-ssh.nix b/pkgs/desktops/plasma-5/3rdparty/addons/krunner-ssh.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "Programie";
> +    repo = "krunner-ssh";
> +    rev = version;
> +    sha256 = "sha256-rFTTvmetDeN6t0axVc+8t1TRiuyPBpwqhvsq2IFxa/A=";
> +  };
> +
> +  postPatch = ''
> +    sed -e 's|Exec=.*|Exec=${placeholder "out"}/libexec/runner.py|' -i ssh-runner.service

```suggestion
    sed -e 's|Exec=.*|Exec=$out/libexec/runner.py|' -i ssh-runner.service
```
For consistency and better readability since you used $out below
