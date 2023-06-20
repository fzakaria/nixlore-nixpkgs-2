From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metawear: init at 1.0.8
Date: Tue, 20 Jun 2023 15:30:33 +0000
Message-ID: <238630.rc1235445649@nixpkgs.nixlore.dev>
In-Reply-To: <238630.patch.532b6a241764@nixpkgs.nixlore.dev>
References: <238630@nixpkgs.nixlore.dev> <238630.patch.532b6a241764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238630#discussion_r1235445649
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metawear/default.nix b/pkgs/development/python-modules/metawear/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-gNEI6P6GslNd1DzFwCFndVIfUvSTPYollGdqkZhQ4Y8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gcc11

I tested this with gcc (12), gcc49 to gcc13. Only gcc49 and gcc11 compiles (`nlohmann_json` in c-binding causing error).

Additional context:
- https://github.com/NixOS/nixpkgs/pull/238628#discussion_r1234459249
- https://github.com/mbientlab/MetaWear-SDK-Cpp/blob/dbe83c59219906be10af08c7586a74db086c71e2/src/metawear/dfu/cpp/json.hpp
