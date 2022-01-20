From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.co2signal: init at 0.4.2
Date: Thu, 20 Jan 2022 13:09:08 +0000
Message-ID: <155848.rc788746992@nixpkgs.nixlore.dev>
In-Reply-To: <155848.patch.fa3190a16cc0@nixpkgs.nixlore.dev>
References: <155848@nixpkgs.nixlore.dev> <155848.patch.fa3190a16cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155848#discussion_r788746992
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/co2signal/default.nix b/pkgs/development/python-modules/co2signal/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ requests ];
> +
> +  pythonImportsCheck = [ "CO2Signal" ];
> +
> +  meta = with lib; {
> +    description = "A package to access the co2signal API ";
> +    homepage = "https://github.com/danielsjf/CO2Signal";
> +    license = licenses.gpl3;

The LICENSE file says `GPLv3`.

```suggestion
    license = licenses.gpl3Only;
```

The `setup.py` file says [`Creative Commons Attribution-Noncommercial-Share Alike license`](https://github.com/danielsjf/CO2Signal/blob/master/setup.py#L9). Upstream could clarify the actual licensing but I would say that GPLv3 seems right.
