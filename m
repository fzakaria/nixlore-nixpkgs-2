From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] python39Packages.python-openstackclient: init at 5.6.0
Date: Sat, 11 Sep 2021 11:08:39 +0000
Message-ID: <137368.rc706599361@nixpkgs.nixlore.dev>
In-Reply-To: <137368.patch.cddb6e320fa1@nixpkgs.nixlore.dev>
References: <137368@nixpkgs.nixlore.dev> <137368.patch.cddb6e320fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137368#discussion_r706599361
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "1ianpk32vwdllpbk4zhfifqb5b064cbmia2hm02lcrh2m76z0zi5";
> +  };
> +
> +  nativeBuildInputs = [
> +    pbr
> +  ];
> +
> +  propagatedBuildInputs = [

Missing runtime dependency when running `./result/bin/openstack` command from `openstackclient`
```suggestion
  propagatedBuildInputs = [
      cliff
```
