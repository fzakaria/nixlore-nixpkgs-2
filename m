From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Mon, 04 Jul 2022 14:21:21 +0000
Message-ID: <178171.rc913052413@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r913052413
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34754,6 +34756,10 @@ with pkgs;
>  
>    nix-simple-deploy = callPackage ../tools/package-management/nix-simple-deploy { };
>  
> +  nix-build-profiler = callPackage ../development/python-modules/nix-build-profiler {
> +    inherit (python3Packages) buildPythonPackage psutil prefixed gnumake-tokenpool;
> +  };

Trying to run `nixpkgs-review` I get:

<pre><font color="#26A269">$ nix-env --option system x86_64-linux -f /home/kevincox/.cache/nixpkgs-review/pr-178171-1/nixpkgs -qaP --xml --out-path --show-trace --meta</font>
<font color="#C01C28">**error:**</font> attribute &apos;<font color="#A347BA">**gnumake-tokenpool**</font>&apos; missing

       <font color="#12488B">**at **</font><font color="#A347BA">**/home/kevincox/.cache/nixpkgs-review/pr-178171-1/nixpkgs/pkgs/top-level/all-packages.nix:34759:86**</font>:

        34758|
        34759|   nix-build-profiler = callPackage ../development/python-modules/nix-build-profiler {
             |                                                                                      <font color="#C01C28">**^**</font>
        34760|     inherit (python3Packages) buildPythonPackage psutil prefixed gnumake-tokenpool;
</pre>
