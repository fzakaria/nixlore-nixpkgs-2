From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Fri, 10 Sep 2021 16:00:18 +0000
Message-ID: <134282.rc706298003@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.0359cd9352cd@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.0359cd9352cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r706298003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-service-types/default.nix b/pkgs/development/python-modules/os-service-types/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postPatch = ''
> +    # This test has circular dependency on keystoneauth1
> +    rm os_service_types/tests/test_remote.py
> +  '';
> +
> +  propagatedBuildInputs = [
> +    pbr

Like all the other pbr's it most likely goes into nativeBuildInputs.
